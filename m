From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] PyQt6: init at 6.4.0
Date: Sat, 20 Aug 2022 23:33:43 +0000
Message-ID: <186689.rc950761284@nixpkgs.nixlore.dev>
In-Reply-To: <186689.rc950749574@nixpkgs.nixlore.dev>
References: <186689@nixpkgs.nixlore.dev> <186689.rc950749574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186689#discussion_r950761284
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -8105,6 +8105,10 @@ in {
>      withWebKit = true;
>    };
>  
> +  pyqt6 = callPackage ../development/python-modules/pyqt/6.x.nix { };

The existing 5 package in that directory is 5.x, followed the same scheme.
