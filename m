From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nitrokey-app2: init at 2.0.1
Date: Sun, 02 Jul 2023 15:37:00 +0000
Message-ID: <239052.rc1249581469@nixpkgs.nixlore.dev>
In-Reply-To: <239052.patch.1dad437933c2@nixpkgs.nixlore.dev>
References: <239052@nixpkgs.nixlore.dev> <239052.patch.1dad437933c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239052#discussion_r1249581469
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/nitrokey-app2/default.nix b/pkgs/tools/security/nitrokey-app2/default.nix
> @@ -0,0 +1,84 @@
> [...]
> +, libsForQt5
> +, pynitrokey
> +, pythonOlder
> +, pyudev
> +}:
> +
> +let
> +  pyqt5-stubs = callPackage ./pyqt5-stubs.nix { };

This sounds more like something top-level which should be under pythonPackages
