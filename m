From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [21.11] nix_2_7: init
Date: Sat, 26 Mar 2022 15:36:59 +0000
Message-ID: <165847.rc835777797@nixpkgs.nixlore.dev>
In-Reply-To: <165847.patch.7dc8b4b813c4@nixpkgs.nixlore.dev>
References: <165847@nixpkgs.nixlore.dev> <165847.patch.7dc8b4b813c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165847#discussion_r835777797
X-GitHub-Login: ajs124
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

could be `rev = version;`. which it is for `nix_2_7`, so that would be consistent.
