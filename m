From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] singularity: 3.6.2 -> 3.6.4
Date: Wed, 21 Oct 2020 11:56:28 +0000
Message-ID: <100896.rc509216398@nixpkgs.nixlore.dev>
In-Reply-To: <100896.patch.7aa0ff7dfd3b@nixpkgs.nixlore.dev>
References: <100896@nixpkgs.nixlore.dev> <100896.patch.7aa0ff7dfd3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100896#discussion_r509216398
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/singularity/default.nix b/pkgs/applications/virtualization/singularity/default.nix
> @@ -18,11 +18,11 @@ with lib;
>  
>  buildGoPackage rec {
>    pname = "singularity";
> -  version = "3.6.2";
> +  version = "3.6.4";
>  
>    src = fetchurl {

Just out of for curiousity, can it be downloaded via fetchFromGitHub?
