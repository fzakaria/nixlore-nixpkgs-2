From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [21.11] nix_2_7: init
Date: Sat, 26 Mar 2022 17:03:41 +0000
Message-ID: <165847.rc835786371@nixpkgs.nixlore.dev>
In-Reply-To: <165847.rc835777797@nixpkgs.nixlore.dev>
References: <165847@nixpkgs.nixlore.dev> <165847.rc835777797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165847#discussion_r835786371
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
> @@ -273,4 +273,33 @@ in rec {
> [...]
>  
> +  nix_2_6 = lib.lowPrio (callPackage common rec {
> +    pname = "nix";
> +    version = "2.6.1";
> +    src = fetchFromGitHub {
> +      owner = "NixOS";
> +      repo = "nix";
> +      rev = "2.6.1";

I've just gone and removed nix_2_6 completely since it's not supported anyway :)
