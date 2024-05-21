From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/kanidm: add basic provisioning
Date: Tue, 21 May 2024 13:18:37 +0000
Message-ID: <251598.rc1608321741@nixpkgs.nixlore.dev>
In-Reply-To: <251598.rc1608171619@nixpkgs.nixlore.dev>
References: <251598@nixpkgs.nixlore.dev> <251598.rc1608171619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251598#discussion_r1608321741
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kanidm/package.nix b/pkgs/by-name/ka/kanidm/package.nix
> @@ -81,12 +90,15 @@ rustPlatform.buildRustPackage rec {
>      mv $out/lib/libpam_kanidm.so $out/lib/pam_kanidm.so
>    '';
>  
> +  doCheck = false;

Oh. Thanks for noticing, that was by mistake and shouldn't have been included! Sorry
