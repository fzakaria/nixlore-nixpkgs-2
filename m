From: "ifurther" <ifurther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pyjnius: init at 1.4.0
Date: Sat, 11 Jun 2022 11:09:50 +0000
Message-ID: <177170.rc895010402@nixpkgs.nixlore.dev>
In-Reply-To: <177170.rc894856079@nixpkgs.nixlore.dev>
References: <177170@nixpkgs.nixlore.dev> <177170.rc894856079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177170#discussion_r895010402
X-GitHub-Login: ifurther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyjnius/default.nix b/pkgs/development/python-modules/pyjnius/default.nix
> @@ -0,0 +1,33 @@
> +{ buildPythonPackage
> +, cython
> +, fetchPypi
> +, isPy3k
> +, jdk
> +, lib
> +, six
> +, pythonOlder

OK, I removed
