From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.{confuse,mediafile}: init
Date: Mon, 29 Jun 2020 21:18:09 +0000
Message-ID: <91789.rc447259734@nixpkgs.nixlore.dev>
In-Reply-To: <91789.patch.b2d12f3db253@nixpkgs.nixlore.dev>
References: <91789@nixpkgs.nixlore.dev> <91789.patch.b2d12f3db253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91789#discussion_r447259734
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/confuse/default.nix b/pkgs/development/python-modules/confuse/default.nix
> @@ -0,0 +1,18 @@
> +{ buildPythonPackage
> +, enum34
> +, fetchPypi
> +, lib
> +, pythonOlder
> +, pythonPackages
> +}:

```suggestion
}:

```
