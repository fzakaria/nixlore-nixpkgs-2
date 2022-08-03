From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librealsense: add enableGUI switch
Date: Wed, 03 Aug 2022 13:27:11 +0000
Message-ID: <175048.rc936662315@nixpkgs.nixlore.dev>
In-Reply-To: <175048.patch.6a5f7b66ca60@nixpkgs.nixlore.dev>
References: <175048@nixpkgs.nixlore.dev> <175048.patch.6a5f7b66ca60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175048#discussion_r936662315
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -23319,6 +23319,10 @@ with pkgs;
>      cudaSupport = false;
>    };
>  
> +  librealsenseWithGUI = callPackage ../development/libraries/librealsense {

```suggestion
  librealsense-gui = callPackage ../development/libraries/librealsense {
```
looks better to me
