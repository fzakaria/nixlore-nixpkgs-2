From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphene: fix homepage
Date: Wed, 29 Dec 2021 05:51:52 +0000
Message-ID: <152479.rc776162882@nixpkgs.nixlore.dev>
In-Reply-To: <152479.rc776119510@nixpkgs.nixlore.dev>
References: <152479@nixpkgs.nixlore.dev> <152479.rc776119510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152479#discussion_r776162882
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/graphene/default.nix b/pkgs/development/libraries/graphene/default.nix
> @@ -94,7 +94,7 @@ stdenv.mkDerivation rec {
>  
>    meta = with lib; {
>      description = "A thin layer of graphic data types";
> -    homepage = "https://ebassi.github.com/graphene";
> +    homepage = "https://github.com/ebassi/graphene";

Generally I have a preference for the repo, as that's usually what I want when troubleshooting... :/
