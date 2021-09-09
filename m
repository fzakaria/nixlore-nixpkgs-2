From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.notus-scanner: init at unstable-2021-09-05
Date: Thu, 09 Sep 2021 07:34:28 +0000
Message-ID: <137136.rc705064941@nixpkgs.nixlore.dev>
In-Reply-To: <137136.patch.b51ce7410659@nixpkgs.nixlore.dev>
References: <137136@nixpkgs.nixlore.dev> <137136.patch.b51ce7410659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137136#discussion_r705064941
X-GitHub-Login: samuela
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

nit: it would be nice to alphabetize
