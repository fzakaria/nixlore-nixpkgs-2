From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.nc_dnsapi: init at 0.1.5
Date: Wed, 19 Oct 2022 13:48:54 +0000
Message-ID: <195925.rc999481156@nixpkgs.nixlore.dev>
In-Reply-To: <195925.patch.3819d5f7c09b@nixpkgs.nixlore.dev>
References: <195925@nixpkgs.nixlore.dev> <195925.patch.3819d5f7c09b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195925#discussion_r999481156
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -6150,6 +6150,8 @@ in {
>  
>    nbxmpp = callPackage ../development/python-modules/nbxmpp { };
>  
> +  nc_dnsapi = callPackage ../development/python-modules/nc_dnsapi { };

```suggestion
  nc-dnsapi = callPackage ../development/python-modules/nc-dnsapi { };
```
