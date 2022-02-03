From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] redux: init at 1.2.2
Date: Thu, 03 Feb 2022 23:08:19 +0000
Message-ID: <156733.rc799042392@nixpkgs.nixlore.dev>
In-Reply-To: <156733.patch.d4e5a11c50b1@nixpkgs.nixlore.dev>
References: <156733@nixpkgs.nixlore.dev> <156733.patch.d4e5a11c50b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156733#discussion_r799042392
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -28380,6 +28380,8 @@ with pkgs;
>  
>    renoise = callPackage ../applications/audio/renoise {};
>  
> +  redux = callPackage ../applications/audio/redux {};

The standard is to use `{ }` in `all-packages.nix`, although not all packages do so.
