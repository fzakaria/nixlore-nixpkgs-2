From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] PyQt6: init at 6.4.0
Date: Sat, 20 Aug 2022 23:38:16 +0000
Message-ID: <186689.rc950761614@nixpkgs.nixlore.dev>
In-Reply-To: <186689.rc950749689@nixpkgs.nixlore.dev>
References: <186689@nixpkgs.nixlore.dev> <186689.rc950749689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186689#discussion_r950761614
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyqt/6.x.nix b/pkgs/development/python-modules/pyqt/6.x.nix
> @@ -0,0 +1,138 @@
> [...]
> +, pyqt6-sip
> +, pyqt-builder
> +, qt6Packages
> +, withConnectivity ? false
> +, withMultimedia ? false
> +, withWebKit ? false
> +, withWebSockets ? false
> +, withLocation ? false

It could be, can remove the options.

Do I need to remove them from the 5.x package?
