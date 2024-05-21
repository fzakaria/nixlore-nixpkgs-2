From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/kanidm: add basic provisioning
Date: Tue, 21 May 2024 11:38:25 +0000
Message-ID: <251598.rc1608171619@nixpkgs.nixlore.dev>
In-Reply-To: <251598.patch.558fa6abc6d7@nixpkgs.nixlore.dev>
References: <251598@nixpkgs.nixlore.dev> <251598.patch.558fa6abc6d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251598#discussion_r1608171619
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kanidm/package.nix b/pkgs/by-name/ka/kanidm/package.nix
> @@ -81,12 +90,15 @@ rustPlatform.buildRustPackage rec {
>      mv $out/lib/libpam_kanidm.so $out/lib/pam_kanidm.so
>    '';
>  
> +  doCheck = false;

Was this for local building or is this on purpose?
