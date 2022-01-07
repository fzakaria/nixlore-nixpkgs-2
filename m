From: "voidus" <voidus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "python3Packages.pip-tools: 6.3.1 -> 6.4.0"
Date: Fri, 07 Jan 2022 17:30:25 +0000
Message-ID: <152882.c1007593932@nixpkgs.nixlore.dev>
In-Reply-To: <152882@nixpkgs.nixlore.dev>
References: <152882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152882#issuecomment-1007593932
X-GitHub-Login: voidus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just as an outside perspective: This issue forced me to pin nixpkgs to an old version and now I'm watching a lot of things compile since the caches don't have the packages anymore.

This is probably not the right place to ask, but when do you think staging-next will be on master?

I've also considered using nixpkgs from the staging-next branch, but it doesn't seem to have the new pip version: https://github.com/NixOS/nixpkgs/blob/staging-next/pkgs/development/python-modules/pip/default.nix

Am I misunderstanding something?
