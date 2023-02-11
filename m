From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] julia1.9.0beta2 -> julia1.9.0beta4
Date: Sat, 11 Feb 2023 23:05:42 +0000
Message-ID: <215818.rc1103708250@nixpkgs.nixlore.dev>
In-Reply-To: <215818@nixpkgs.nixlore.dev>
References: <215818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215818#discussion_r1103708250
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/julia/1.9.nix b/pkgs/development/compilers/julia/1.9.nix
> @@ -88,7 +88,7 @@ stdenv.mkDerivation rec {
>      description = "High-level performance-oriented dynamical language for technical computing";
>      homepage = "https://julialang.org/";
>      license = licenses.mit;
> -    maintainers = with maintainers; [ nickcao ];
> +    maintainers = with maintainers; [ nickcao joshniemela ];

need to add to `maintainers/maintainer-list.nix`
