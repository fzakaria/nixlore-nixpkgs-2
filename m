From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.panflute: init at 2.0.5
Date: Sun, 31 Jan 2021 14:28:13 +0000
Message-ID: <111463.rc567434245@nixpkgs.nixlore.dev>
In-Reply-To: <111463.rc567429410@nixpkgs.nixlore.dev>
References: <111463@nixpkgs.nixlore.dev> <111463.rc567429410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111463#discussion_r567434245
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/panflute/default.nix b/pkgs/development/python-modules/panflute/default.nix
> @@ -0,0 +1,30 @@
> +{ lib
> +, python3Packages

and python3Packages can't be used in python-modules.
