From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] qt6: init at 6.2.0
Date: Thu, 25 Nov 2021 11:28:26 +0000
Message-ID: <141883.rc756806272@nixpkgs.nixlore.dev>
In-Reply-To: <141883.patch.70cffc4f08b1@nixpkgs.nixlore.dev>
References: <141883@nixpkgs.nixlore.dev> <141883.patch.70cffc4f08b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141883#discussion_r756806272
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -27253,6 +27253,7 @@ with pkgs;
>    pybitmessage = callPackage ../applications/networking/instant-messengers/pybitmessage { };
>  
>    qarma = libsForQt5.callPackage ../tools/misc/qarma { };
> +  qarmaForQt6 = libsForQt6.callPackage ../tools/misc/qarma-for-qt6 { };

```suggestion
  qarma_qt6 = libsForQt6.callPackage ../tools/misc/qarma/qt6.nix { };
```
I would expect that it would be called like this. Also we can put the file into the same directory as the normal qarma.
