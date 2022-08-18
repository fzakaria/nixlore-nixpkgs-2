From: "jpetrucciani" <jpetrucciani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.lizard: init at 1.17.10
Date: Thu, 18 Aug 2022 14:35:24 +0000
Message-ID: <187155.rc949223557@nixpkgs.nixlore.dev>
In-Reply-To: <187155.rc948759362@nixpkgs.nixlore.dev>
References: <187155@nixpkgs.nixlore.dev> <187155.rc948759362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187155#discussion_r949223557
X-GitHub-Login: jpetrucciani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/lizard/default.nix b/pkgs/development/python-modules/lizard/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +, fetchPypi
> +, pythonOlder
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "lizard";
> +  version = "1.17.10";
> +  disabled = pythonOlder "3.6";

Great idea! I'll update
