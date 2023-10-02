From: "water-sucks" <water-sucks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bruno: init at 0.17.0
Date: Mon, 02 Oct 2023 22:39:09 +0000
Message-ID: <258341.c1743868869@nixpkgs.nixlore.dev>
In-Reply-To: <258341@nixpkgs.nixlore.dev>
References: <258341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258341#issuecomment-1743868869
X-GitHub-Login: water-sucks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not 100 % sure this is how that problem should be fixed, but I know that adding wrapGAppsHook alone won't do it, because it only searches the bin and libexec folders (see https://github.com/NixOS/nixpkgs/issues/247926).

Your fix works, some existing packages do use `wrapGApp` directly to get around the problem as well, so no worries. I'll push the fix.
