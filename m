From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoModule/vend: use upstream instead of fork
Date: Wed, 19 Aug 2020 16:35:02 +0000
Message-ID: <95487.rc473168009@nixpkgs.nixlore.dev>
In-Reply-To: <95487.patch.7624e09d2646@nixpkgs.nixlore.dev>
References: <95487@nixpkgs.nixlore.dev> <95487.patch.7624e09d2646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95487#discussion_r473168009
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mautrix-whatsapp/default.nix b/pkgs/servers/mautrix-whatsapp/default.nix
> @@ -13,7 +13,7 @@ buildGoModule rec {
>  
>    buildInputs = [ olm ];
>  
> -  vendorSha256 = "05cqwprd1rcciw27wyz7lj1s3zmz2vq093vw1cx3kkjyf6lq8sk6";
> +  vendorSha256 = "1dmlqhhwmc0k9nbab5j8sl20b8d6b5yrmcdf7ibaiqh7i16zrp3s";

Because of this we should not wait too long to merge it to get in before the branch off.
