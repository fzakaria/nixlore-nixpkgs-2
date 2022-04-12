From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cloudflared: 2022.4.0 -> 2022.4.1 + fix tests for linux
Date: Tue, 12 Apr 2022 11:57:15 +0000
Message-ID: <167419.rc848349978@nixpkgs.nixlore.dev>
In-Reply-To: <167419.patch.3c981e0ad329@nixpkgs.nixlore.dev>
References: <167419@nixpkgs.nixlore.dev> <167419.patch.3c981e0ad329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167419#discussion_r848349978
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cloudflared/default.nix b/pkgs/applications/networking/cloudflared/default.nix
> @@ -13,7 +13,13 @@ buildGoModule rec {
>  
>    vendorSha256 = null;
>  
> -  doCheck = false;
> +  postPatch = ''

Please add some comments why the tests fail.
