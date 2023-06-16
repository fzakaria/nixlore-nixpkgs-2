From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.async-tkinter-loop: init at 0.8.1
Date: Fri, 16 Jun 2023 06:41:01 +0000
Message-ID: <235802.rc1231839584@nixpkgs.nixlore.dev>
In-Reply-To: <235802.patch.06db1e6aeb9d@nixpkgs.nixlore.dev>
References: <235802@nixpkgs.nixlore.dev> <235802.patch.06db1e6aeb9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235802#discussion_r1231839584
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/async-tkinter-loop/default.nix b/pkgs/development/python-modules/async-tkinter-loop/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +, pkgs
> +, python3
> +, buildPythonPackage
> +, fetchPypi
> +, poetry-core
> +, pythonRelaxDepsHook
> +}:
> +buildPythonPackage rec {

```suggestion
}:

buildPythonPackage rec {
```
insert a blank line,
