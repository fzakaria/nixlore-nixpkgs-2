From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] maui-shell: init at 0.5.6
Date: Thu, 22 Dec 2022 18:26:19 +0000
Message-ID: <205800.rc1055743630@nixpkgs.nixlore.dev>
In-Reply-To: <205800.patch.7201151ad305@nixpkgs.nixlore.dev>
References: <205800@nixpkgs.nixlore.dev> <205800.patch.7201151ad305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205800#discussion_r1055743630
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6000,6 +6000,8 @@ with pkgs;
>      inherit (darwin.apple_sdk.frameworks) CoreFoundation Security;
>    };
>  
> +  cask-server = libsForQt5.callPackage ../applications/misc/cask-server { };

Shouldn't this be in `qt5-packages.nix`?
