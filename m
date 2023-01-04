From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.slack-bolt: init at 1.16.1
Date: Wed, 04 Jan 2023 15:38:50 +0000
Message-ID: <208906.rc1061613678@nixpkgs.nixlore.dev>
In-Reply-To: <208906.patch.124c83d5b3e8@nixpkgs.nixlore.dev>
References: <208906@nixpkgs.nixlore.dev> <208906.patch.124c83d5b3e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208906#discussion_r1061613678
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/boddle/default.nix b/pkgs/development/python-modules/boddle/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +, pythonOlder
> +, bottle
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "boddle";
> +  version = "0.2.9";
> +  disabled = pythonOlder "3.7";

Not required at the moment but perhaps in the future.

```suggestion
  version = "0.2.9";
  format = "setuptools";

  disabled = pythonOlder "3.7";
```
