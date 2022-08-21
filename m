From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] PyQt6: init at 6.4.0
Date: Sun, 21 Aug 2022 00:43:19 +0000
Message-ID: <186689.rc950765836@nixpkgs.nixlore.dev>
In-Reply-To: <186689.rc950749574@nixpkgs.nixlore.dev>
References: <186689@nixpkgs.nixlore.dev> <186689.rc950749574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186689#discussion_r950765836
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -8105,6 +8105,10 @@ in {
>      withWebKit = true;
>    };
>  
> +  pyqt6 = callPackage ../development/python-modules/pyqt/6.x.nix { };

At least in the python-modules directory multiple versions always have the least amount digest required to identify the file.
