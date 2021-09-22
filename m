From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.notus-scanner: init at unstable-2021-09-05
Date: Wed, 22 Sep 2021 09:08:20 +0000
Message-ID: <137136.rc713745578@nixpkgs.nixlore.dev>
In-Reply-To: <137136.rc705064941@nixpkgs.nixlore.dev>
References: <137136@nixpkgs.nixlore.dev> <137136.rc705064941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137136#discussion_r713745578
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/notus-scanner/default.nix b/pkgs/development/python-modules/notus-scanner/default.nix
> @@ -0,0 +1,46 @@
> +{ lib
> +, buildPythonPackage
> +, fetchFromGitHub
> +, paho-mqtt
> +, poetry
> +, psutil
> +, pytestCheckHook
> +, pythonOlder

Hmm, there is `lib` and the rest is in alphabetical order.
