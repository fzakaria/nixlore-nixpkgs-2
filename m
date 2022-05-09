From: "kfollesdal" <kfollesdal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.httpie-ntlm: init at 1.0.2
Date: Mon, 09 May 2022 07:55:28 +0000
Message-ID: <169302.rc867732753@nixpkgs.nixlore.dev>
In-Reply-To: <169302.rc866285638@nixpkgs.nixlore.dev>
References: <169302@nixpkgs.nixlore.dev> <169302.rc866285638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169302#discussion_r867732753
X-GitHub-Login: kfollesdal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/httpie-ntlm/default.nix b/pkgs/development/python-modules/httpie-ntlm/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +, isPy39
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "httpie-ntlm";
> +  version = "1.0.2";
> +  format = "setuptools";
> +  disabled = ! isPy39; # Need same python version as httpie application

> Please use pythonOlder/pythonAtLeast

Thanks @SuperSandro2000 for improvement.
