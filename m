From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] i3-resurrect: init at 1.4.3
Date: Wed, 25 Nov 2020 01:55:37 +0000
Message-ID: <104324.rc530057608@nixpkgs.nixlore.dev>
In-Reply-To: <104324.patch.9ce1ec8d2df8@nixpkgs.nixlore.dev>
References: <104324@nixpkgs.nixlore.dev> <104324.patch.9ce1ec8d2df8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104324#discussion_r530057608
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -21717,6 +21717,8 @@ in
>  
>    i3-layout-manager = callPackage ../applications/window-managers/i3/layout-manager.nix { };
>  
> +  i3-resurrect = python3Packages.callPackage ../applications/window-managers/i3/i3-resurrect.nix { };

```suggestion
  i3-resurrect = python3Packages.callPackage ../applications/window-managers/i3/i3-resurrect.nix { };
```

to make the editor check happy.
