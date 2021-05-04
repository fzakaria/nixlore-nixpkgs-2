From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.markdown-it-py: 0.6.2 -> 1.0.0; python3Packages.jupytext: 1.11.0 -> 1.11.2
Date: Tue, 04 May 2021 06:44:13 +0000
Message-ID: <121648.rc625541727@nixpkgs.nixlore.dev>
In-Reply-To: <121648.patch.11c3036bfffe@nixpkgs.nixlore.dev>
References: <121648@nixpkgs.nixlore.dev> <121648.patch.11c3036bfffe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121648#discussion_r625541727
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mdit-py-plugins/default.nix b/pkgs/development/python-modules/mdit-py-plugins/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +, markdown-it-py
> +, pytest-cov
> +, pytest-regressions
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "mdit-py-plugins";
> +  version = "0.2.8";

```suggestion
  version = "0.2.8";
  disabled = pythonOlder "3.6";
```
