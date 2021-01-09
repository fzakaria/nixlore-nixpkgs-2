From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pyhaversion: 3.4.2 -> 20.12.1
Date: Sat, 09 Jan 2021 22:50:16 +0000
Message-ID: <108777.rc554482479@nixpkgs.nixlore.dev>
In-Reply-To: <108777.patch.717020f3f6f2@nixpkgs.nixlore.dev>
References: <108777@nixpkgs.nixlore.dev> <108777.patch.717020f3f6f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108777#discussion_r554482479
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/awesomeversion/default.nix b/pkgs/development/python-modules/awesomeversion/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +, fetchFromGitHub
> +, pytestCheckHook
> +, requests
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "awesomeversion";
> +  version = "20.12.5";

```suggestion
  version = "20.12.5";
  disabled = pythonOlder "3.8";
```
