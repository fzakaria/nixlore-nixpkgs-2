From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] synology-drive: init at 3.0.1-12674
Date: Tue, 16 Nov 2021 12:42:38 +0000
Message-ID: <141977.rc750232663@nixpkgs.nixlore.dev>
In-Reply-To: <141977.patch.603d74c2e447@nixpkgs.nixlore.dev>
References: <141977@nixpkgs.nixlore.dev> <141977.patch.603d74c2e447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141977#discussion_r750232663
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -26728,6 +26728,8 @@ with pkgs;
>      mlt-qt5 = libsForQt514.mlt;
>    };
>  
> +  synology-drive = callPackage ../applications/networking/synology-drive { };

```suggestion
  synology-drive = libsForQt5.callPackage ../applications/networking/synology-drive { };
```
