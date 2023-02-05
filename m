From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python310Packages.accelerate: init at 0.16.0
Date: Sun, 05 Feb 2023 08:06:04 +0000
Message-ID: <214694.rc1096640410@nixpkgs.nixlore.dev>
In-Reply-To: <214694.patch.b447ddeec57f@nixpkgs.nixlore.dev>
References: <214694@nixpkgs.nixlore.dev> <214694.patch.b447ddeec57f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214694#discussion_r1096640410
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/accelerate/default.nix b/pkgs/development/python-modules/accelerate/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +buildPythonPackage rec {
> +  pname = "accelerate";
> +  version = "0.16.0";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-0T4w8+bev7Rsrae5Ma+FVgYZtqaoOdDK/uq27XxqSY0=";

```suggestion
    hash = "sha256-0T4w8+bev7Rsrae5Ma+FVgYZtqaoOdDK/uq27XxqSY0=";
```
