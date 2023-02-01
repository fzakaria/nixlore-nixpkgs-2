From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pianotrans: init at 1.0
Date: Wed, 01 Feb 2023 01:01:20 +0000
Message-ID: <163568.rc1092643722@nixpkgs.nixlore.dev>
In-Reply-To: <163568.patch.1b460f28fcf0@nixpkgs.nixlore.dev>
References: <163568@nixpkgs.nixlore.dev> <163568.patch.1b460f28fcf0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163568#discussion_r1092643722
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torchlibrosa/default.nix b/pkgs/development/python-modules/torchlibrosa/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +, librosa
> +, numpy
> +, torch
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "torchlibrosa";
> +  version = "0.0.9";

```suggestion
  version = "0.0.9";
  format = "setuptools";
```
