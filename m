From: "j0lol" <j0lol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notesnook: init at 2.5.7
Date: Sat, 07 Jan 2023 13:51:26 +0000
Message-ID: <209203.c1374488634@nixpkgs.nixlore.dev>
In-Reply-To: <209203@nixpkgs.nixlore.dev>
References: <209203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209203#issuecomment-1374488634
X-GitHub-Login: j0lol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thecodrr 

This dependency is not present in package-lock.json: https://github.com/streetwriters/notesnook/blob/c0bc7866693a8f20eea20fbc9f87a2945c77b648/apps/web/package.json#L48

from nixos discord:
> localforage-getitems. If it's uploaded to the registry it would work fine (since then npm doesn't need to special-case the build process) or it can be replaced, have package-lock.json added, etc.
