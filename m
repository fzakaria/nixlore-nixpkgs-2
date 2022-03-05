From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] netbox: init at 3.1.10
Date: Sat, 05 Mar 2022 18:46:34 +0000
Message-ID: <162624.rc820136355@nixpkgs.nixlore.dev>
In-Reply-To: <162624.patch.ce84aa3051bf@nixpkgs.nixlore.dev>
References: <162624@nixpkgs.nixlore.dev> <162624.patch.ce84aa3051bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162624#discussion_r820136355
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -8121,6 +8121,8 @@ with pkgs;
>  
>    netbootxyz-efi = callPackage ../tools/misc/netbootxyz-efi { };
>  
> +  netbox = callPackage ../servers/web-apps/netbox { plugins = []; };

```suggestion
  netbox = callPackage ../servers/web-apps/netbox { };
```
