From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eddie-ui: init at 2.20.0
Date: Sun, 27 Dec 2020 23:38:35 +0000
Message-ID: <105195.rc549176977@nixpkgs.nixlore.dev>
In-Reply-To: <105195.patch.cce47ea218bf@nixpkgs.nixlore.dev>
References: <105195@nixpkgs.nixlore.dev> <105195.patch.cce47ea218bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105195#discussion_r549176977
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -28675,4 +28675,6 @@ in
>  
>    psftools = callPackage ../os-specific/linux/psftools {};
>  
> +  eddie-ui = callPackage ../applications/networking/eddie-ui/default.nix {};

Please sort this into a fitting category and there alphabetically.

```suggestion
  eddie-ui = callPackage ../applications/networking/eddie-ui/default.nix { };
```
