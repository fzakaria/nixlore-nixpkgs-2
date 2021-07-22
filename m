From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pygame-gui: init at 0.5.7
Date: Thu, 22 Jul 2021 01:09:37 +0000
Message-ID: <130328.rc674439863@nixpkgs.nixlore.dev>
In-Reply-To: <130328.patch.e0640636a801@nixpkgs.nixlore.dev>
References: <130328@nixpkgs.nixlore.dev> <130328.patch.e0640636a801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130328#discussion_r674439863
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -5990,6 +5990,8 @@ in {
>  
>    pygame = callPackage ../development/python-modules/pygame { };
>  
> +  pygame_gui = callPackage ../development/python-modules/pygame_gui { };

```suggestion
  pygame-gui = callPackage ../development/python-modules/pygame-gui { };
```
new packages should be normalized and old ones eventually converted.
