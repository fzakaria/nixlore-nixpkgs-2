From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/10]_texlive.combine:_move_dependencies_to_attribu?= =?utf-8?q?te_tlDeps,_resolve_them_=E2=80=A6?=
Date: Sat, 11 Mar 2023 20:59:06 +0000
Message-ID: <218331.rc1133147076@nixpkgs.nixlore.dev>
In-Reply-To: <218331.rc1127231454@nixpkgs.nixlore.dev>
References: <218331@nixpkgs.nixlore.dev> <218331.rc1127231454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218331#discussion_r1133147076
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/auto-multiple-choice/default.nix b/pkgs/applications/misc/auto-multiple-choice/default.nix
> @@ -137,6 +136,11 @@ stdenv.mkDerivation rec {
>      XMLWriter
>    ]);
>  
> +  passthru = {
> +    tlType = "run";
> +    pkgs = [ finalAttrs.finalPackage ];

I have updated the page, does it look ok?
