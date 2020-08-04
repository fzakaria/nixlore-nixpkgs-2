From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildGoModule: change doCheck default to true
Date: Tue, 04 Aug 2020 06:32:02 +0000
Message-ID: <94632.rc464828645@nixpkgs.nixlore.dev>
In-Reply-To: <94632.rc464825303@nixpkgs.nixlore.dev>
References: <94632@nixpkgs.nixlore.dev> <94632.rc464825303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94632#discussion_r464828645
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/helmsman/default.nix b/pkgs/applications/networking/cluster/helmsman/default.nix
> @@ -13,6 +13,8 @@ buildGoModule rec {
>  
>    vendorSha256 = "05vnysr5r3hbayss1pyifgp989kjw81h95iack8ady62k6ys5njl";
>  
> +  doCheck = false;

By checking them and making PRs but not all at once. I wanted this to be a no-rebuild PR so it's an easy merge.

I wanted to flip the default now while it isn't to much trouble and so it applies to `buildGoPackage` -> `buildGoModule` changes and new packages.
