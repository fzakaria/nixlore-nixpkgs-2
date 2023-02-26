From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.notifications-android-tv: init at 1.0.0
Date: Sun, 26 Feb 2023 15:54:39 +0000
Message-ID: <217684.rc1118109607@nixpkgs.nixlore.dev>
In-Reply-To: <217684.rc1114417765@nixpkgs.nixlore.dev>
References: <217684@nixpkgs.nixlore.dev> <217684.rc1114417765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217684#discussion_r1118109607
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/notifications-android-tv/default.nix b/pkgs/development/python-modules/notifications-android-tv/default.nix
> @@ -0,0 +1,32 @@
> +{ lib
> +, python3
> +, fetchPypi
> +}:
> +
> +python3.pkgs.buildPythonPackage rec {

@figsoda, thanks.
