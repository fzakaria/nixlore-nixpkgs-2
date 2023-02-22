From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.notifications-android-tv: init at 1.0.0
Date: Wed, 22 Feb 2023 19:05:18 +0000
Message-ID: <217684.rc1114836281@nixpkgs.nixlore.dev>
In-Reply-To: <217684.rc1114417765@nixpkgs.nixlore.dev>
References: <217684@nixpkgs.nixlore.dev> <217684.rc1114417765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217684#discussion_r1114836281
X-GitHub-Login: figsoda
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

I will update nix-init's style since that seems like the preferred style
