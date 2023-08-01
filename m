From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnupg: add a patch to fix emacs easypg
Date: Tue, 01 Aug 2023 11:35:40 +0000
Message-ID: <245479.c1660135283@nixpkgs.nixlore.dev>
In-Reply-To: <245479@nixpkgs.nixlore.dev>
References: <245479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245479#issuecomment-1660135283
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is with my current observation, that this commit has not been merged into the 2.4 stable branch. So it will only be seen in 3.0 . This way it would not break and therefore, we would not be notified, but this allows us eventually to remove the patch without having to go through another staging iteration again.

We don't have both versions intree and we want to notice when an upgrade lands that makes the patch redundant. 

The bigger problem right now is: why does the manual not build?
