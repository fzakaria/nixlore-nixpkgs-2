From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texlive: use version info from tlpdb instead of hardcoding
Date: Sun, 26 Mar 2023 07:30:51 +0000
Message-ID: <206763.rc1148496506@nixpkgs.nixlore.dev>
In-Reply-To: <206763.patch.c4b05347015d@nixpkgs.nixlore.dev>
References: <206763@nixpkgs.nixlore.dev> <206763.patch.c4b05347015d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206763#discussion_r1148496506
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/UPGRADING.md b/pkgs/tools/typesetting/tex/texlive/UPGRADING.md
> @@ -1,62 +1,46 @@
> [...]
> -
> -To upgrade the package snapshot, follow this process:
> -
> -
> -### Snapshot sources and texlive package database
> -
> -Mirror the current CTAN archive to our mirror(s) and IPFS (URLs in `default.nix`).
> -See https://tug.org/texlive/acquire-mirror.html for instructions.

I'm so glad this was removed. When I first read this document, this really confused me ("I'm supposed to do what?")
