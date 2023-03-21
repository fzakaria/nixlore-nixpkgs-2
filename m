From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] texlive: 2022 -> 2023
Date: Tue, 21 Mar 2023 14:51:13 +0000
Message-ID: <222142.rc1143514381@nixpkgs.nixlore.dev>
In-Reply-To: <222142.rc1143064432@nixpkgs.nixlore.dev>
References: <222142@nixpkgs.nixlore.dev> <222142.rc1143064432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222142#discussion_r1143514381
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/combine.nix b/pkgs/tools/typesetting/tex/texlive/combine.nix
> @@ -293,6 +293,9 @@ in (buildEnv {
>    # caches for it.
>    ''
>      if [[ -e "$out/bin/mtxrun" ]]; then

That would not work if user provides an overridden version.
