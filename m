From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.fiblary3: init at 0.1.12
Date: Sun, 13 Feb 2022 22:11:29 +0000
Message-ID: <114049.rc805422764@nixpkgs.nixlore.dev>
In-Reply-To: <114049@nixpkgs.nixlore.dev>
References: <114049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114049#discussion_r805422764
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fiblary3/default.nix b/pkgs/development/python-modules/fiblary3/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "fiblary3";
> +  version = "0.1.12";
> +  disabled = !isPy3k;
> +
> +  src = fetchPypi {
> +    pname = "fiblary3-fork";
> +    inherit version;

```suggestion
    inherit pname version;
```
