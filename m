From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Repackage node2nix generated packages using buildNpmPackage
Date: Fri, 14 Nov 2025 03:41:29 +0000
Message-ID: <229475.c3530693484@nixpkgs.nixlore.dev>
In-Reply-To: <229475@nixpkgs.nixlore.dev>
References: <229475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229475#issuecomment-3530693484
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Don't beat yourself up about the remaining packages. That's shitty work nobody should spend any time on in the first place. I suggest dropping the packages that are not leaf packages and then going through the rest on a case by case basis.

It's been years since we knew nodePackages was a bad idea, we need it to end without burning you out.
