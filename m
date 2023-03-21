From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] texlive: 2022 -> 2023
Date: Tue, 21 Mar 2023 09:05:10 +0000
Message-ID: <222142.rc1143064432@nixpkgs.nixlore.dev>
In-Reply-To: <222142.patch.7401e71d8c34@nixpkgs.nixlore.dev>
References: <222142@nixpkgs.nixlore.dev> <222142.patch.7401e71d8c34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222142#discussion_r1143064432
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/combine.nix b/pkgs/tools/typesetting/tex/texlive/combine.nix
> @@ -293,6 +293,9 @@ in (buildEnv {
>    # caches for it.
>    ''
>      if [[ -e "$out/bin/mtxrun" ]]; then

I suppose it's also time to check whether `bin.context` is in the list of packages, as opposed to testing the file on disk.
