From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] exegol: init at 4.3.1
Date: Mon, 11 Dec 2023 10:59:25 +0000
Message-ID: <259785.rc1422301882@nixpkgs.nixlore.dev>
In-Reply-To: <259785.patch.d42c54bbb73b@nixpkgs.nixlore.dev>
References: <259785@nixpkgs.nixlore.dev> <259785.patch.d42c54bbb73b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259785#discussion_r1422301882
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ex/exegol/package.nix b/pkgs/by-name/ex/exegol/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  lib,
> +  python3,
> +}:
> +python3.pkgs.buildPythonApplication rec {
> +  pname = "Exegol";
> +  version = "4.2.5";
> +  format = "setuptools";
> +  doCheck = false;

Add comment helps in the future. Something like:

```suggestion

  # Project has no unit tests
  doCheck = false;
```
