From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.qpageview: init at 0.6.2
Date: Wed, 01 Feb 2023 16:36:02 +0000
Message-ID: <214007.rc1093468157@nixpkgs.nixlore.dev>
In-Reply-To: <214007.patch.1dd838585c5c@nixpkgs.nixlore.dev>
References: <214007@nixpkgs.nixlore.dev> <214007.patch.1dd838585c5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214007#discussion_r1093468157
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qpageview/default.nix b/pkgs/development/python-modules/qpageview/default.nix
> @@ -0,0 +1,33 @@
> +{ lib
> +, python3
> +, fetchFromGitHub
> +, python3Packages
> +, pythonOlder
> +}:
> +
> +python3.pkgs.buildPythonApplication rec {

```suggestion
python3.pkgs.buildPythonPackage rec {
```
