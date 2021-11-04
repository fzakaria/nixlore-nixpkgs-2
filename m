From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] picom-next: init at vNext
Date: Thu, 04 Nov 2021 18:28:57 +0000
Message-ID: <142171.rc743102552@nixpkgs.nixlore.dev>
In-Reply-To: <142171.patch.4b5557d9ae09@nixpkgs.nixlore.dev>
References: <142171@nixpkgs.nixlore.dev> <142171.patch.4b5557d9ae09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142171#discussion_r743102552
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -28861,6 +28861,18 @@ with pkgs;
>  
>    picom = callPackage ../applications/window-managers/picom {};
>  
> +  picom-next = picom.overrideAttrs (oldAttrs: rec {
> +  pname = "picom-next";
> +    version = "vNext";

```suggestion
    version = "unstable-YYYY-MM-DD";
```

in accordance with https://nixos.org/manual/nixpkgs/stable/#sec-package-naming
