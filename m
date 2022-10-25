From: "sdedovic" <sdedovic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] vsketch: init at 1.0.0-alpha.0
Date: Tue, 25 Oct 2022 23:16:05 +0000
Message-ID: <178901.rc1005051149@nixpkgs.nixlore.dev>
In-Reply-To: <178901.rc1005050848@nixpkgs.nixlore.dev>
References: <178901@nixpkgs.nixlore.dev> <178901.rc1005050848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178901#discussion_r1005051149
X-GitHub-Login: sdedovic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pnoise/default.nix b/pkgs/development/python-modules/pnoise/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +, buildPythonPackage
> +, fetchFromGitHub
> +, numpy
> +}:
> +
> +buildPythonPackage rec {
> +  version =  "0.2.0";
> +  src = fetchFromGitHub {

```nix
  src = fetchPypi {
    inherit pname version;
    sha256 = "sha256-djgzENYCvMftI1XNM0+OvFuI5x1b/f7jLRuT05gZcs8=";
  };
```
