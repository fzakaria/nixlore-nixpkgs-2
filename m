From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.aiohomekit: init at 0.2.60
Date: Wed, 06 Jan 2021 18:59:13 +0000
Message-ID: <108505.rc552904671@nixpkgs.nixlore.dev>
In-Reply-To: <108505.patch.08bda74d2a5a@nixpkgs.nixlore.dev>
References: <108505@nixpkgs.nixlore.dev> <108505.patch.08bda74d2a5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108505#discussion_r552904671
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiohomekit/default.nix b/pkgs/development/python-modules/aiohomekit/default.nix
> @@ -0,0 +1,48 @@
> +{ lib
> +, buildPythonPackage
> +, cryptography
> +, fetchFromGitHub
> +, poetry
> +, pytest-aiohttp
> +, pytestCheckHook

```suggestion
, pytestCheckHook
, pythonAtLeast
```
