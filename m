From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pijuice: init at 1.7
Date: Wed, 12 Jan 2022 15:33:58 +0000
Message-ID: <154773.rc783189081@nixpkgs.nixlore.dev>
In-Reply-To: <154773.patch.5d888bff2777@nixpkgs.nixlore.dev>
References: <154773@nixpkgs.nixlore.dev> <154773.patch.5d888bff2777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154773#discussion_r783189081
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pijuice/patch-shebang.diff b/pkgs/development/python-modules/pijuice/patch-shebang.diff
> @@ -0,0 +1,9 @@
> +diff --git a/Software/Source/src/pijuice_cli.py b/Software/Source/src/pijuice_cli.py
> +index c366fee..37af383 100644
> +--- a/src/pijuice_cli.py
> ++++ b/src/pijuice_cli.py
> +@@ -1,3 +1,4 @@
> ++#!/usr/bin/python3

Wrong shebang? /usr/bin/python3 doesn't exist on nix
