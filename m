From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pyqt6: init at 6.3.1
Date: Tue, 05 Jul 2022 12:36:48 +0000
Message-ID: <177530.rc913747303@nixpkgs.nixlore.dev>
In-Reply-To: <177530.rc913670884@nixpkgs.nixlore.dev>
References: <177530@nixpkgs.nixlore.dev> <177530.rc913670884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177530#discussion_r913747303
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -7823,12 +7823,22 @@ in {
> [...]
>    pyqt5 = callPackage ../development/python-modules/pyqt/5.x.nix { };
>  
> +  pyqt6 = callPackage ../development/python-modules/pyqt/6.x.nix { };
> +
> +  pyqt6_with_qtmultimedia = self.pyqt6.override {
> +    withMultimedia = true;
> +  };
> +

same for pyqt5_with_qtmultimedia ...
