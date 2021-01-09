From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pyhaversion: 3.4.2 -> 20.12.1
Date: Sat, 09 Jan 2021 22:50:46 +0000
Message-ID: <108777.rc554482516@nixpkgs.nixlore.dev>
In-Reply-To: <108777.rc554482479@nixpkgs.nixlore.dev>
References: <108777@nixpkgs.nixlore.dev> <108777.rc554482479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108777#discussion_r554482516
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

```
  Requirement already satisfied: aiohttp<4.0,>=3.6.1 in /nix/store/pyyzpgwph5q1aajs9f9ni79ddbb096wr-python3.7-aiohttp-3.7.3/lib/python3.7/site-packages (from pyhaversion==master) (3.7.3)
  ERROR: Package 'pyhaversion' requires a different Python: 3.7.9 not in '>=3.8.0'
```
