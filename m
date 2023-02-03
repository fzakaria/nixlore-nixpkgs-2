From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.qpageview: init at 0.6.2
Date: Fri, 03 Feb 2023 00:58:19 +0000
Message-ID: <214007.rc1095242578@nixpkgs.nixlore.dev>
In-Reply-To: <214007.patch.1dd838585c5c@nixpkgs.nixlore.dev>
References: <214007@nixpkgs.nixlore.dev> <214007.patch.1dd838585c5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214007#discussion_r1095242578
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qpageview/default.nix b/pkgs/development/python-modules/qpageview/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +, fetchFromGitHub
> +, python3
> +, buildPythonPackage
> +, python3Packages
> +, pythonOlder
> +}:
> +
> +python3.pkgs.buildPythonPackage rec {

```suggestion
python3Packages.buildPythonPackage rec {
```
Also remove the now unused `python3` argument above.
