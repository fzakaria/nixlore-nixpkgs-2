From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.async-tkinter-loop: init at 0.8.1
Date: Fri, 16 Jun 2023 06:20:47 +0000
Message-ID: <235802.rc1231824019@nixpkgs.nixlore.dev>
In-Reply-To: <235802@nixpkgs.nixlore.dev>
References: <235802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235802#discussion_r1231824019
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/async-tkinker-loop/default.nix b/pkgs/development/python-modules/async-tkinker-loop/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +, pkgs
> +, python3
> +, buildPythonPackage
> +, fetchPypi
> +, poetry-core
> +}:
> +buildPythonPackage rec {
> +  pname = "async-tkinker-loop";

```suggestion
  pname = "async-tkinter-loop";
```
this one.
