From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6Packages.qtstyleplugin-kvantum: init at 1.0.10
Date: Tue, 06 Jun 2023 16:30:56 +0000
Message-ID: <223380.rc1219962898@nixpkgs.nixlore.dev>
In-Reply-To: <223380.patch.3ce4e70bda06@nixpkgs.nixlore.dev>
References: <223380@nixpkgs.nixlore.dev> <223380.patch.3ce4e70bda06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223380#discussion_r1219962898
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qtstyleplugin-kvantum/default.nix b/pkgs/development/libraries/qtstyleplugin-kvantum/default.nix
> @@ -5,8 +5,9 @@
>  , qmake
>  , qtbase
>  , qtsvg
> -, qtx11extras
> -, kwindowsystem
> +, qtx11extras ? null
> +, kwindowsystem ? null

Why are those kept as inputs if they are now unused?
