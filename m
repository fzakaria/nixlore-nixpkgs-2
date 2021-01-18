From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitpert: init at 0.0.7
Date: Mon, 18 Jan 2021 12:01:12 +0000
Message-ID: <95641.rc559517928@nixpkgs.nixlore.dev>
In-Reply-To: <95641.patch.97c68967a8bd@nixpkgs.nixlore.dev>
References: <95641@nixpkgs.nixlore.dev> <95641.patch.97c68967a8bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95641#discussion_r559517928
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/pet/default.nix b/pkgs/development/tools/pet/default.nix
> @@ -13,15 +13,10 @@ buildGoModule rec {
>  
>    vendorSha256 = "0pnd89iqdj3f719xf4iy5r04n51d0rrrf0qb2zjirpw7vh7g82i9";
>  
> -  doCheck = false;

Please remove this change.
