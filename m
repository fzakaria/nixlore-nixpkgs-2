From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] healthchecks: init at 2.2.1
Date: Fri, 03 Jun 2022 10:59:45 +0000
Message-ID: <175919.rc888842040@nixpkgs.nixlore.dev>
In-Reply-To: <175919.patch.1646a144f4ef@nixpkgs.nixlore.dev>
References: <175919@nixpkgs.nixlore.dev> <175919.patch.1646a144f4ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175919#discussion_r888842040
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/segno/default.nix b/pkgs/development/python-modules/segno/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +, pyzbar
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "segno";
> +  version = "1.5.2";
> +
> +  # Fetch source from GitHub, because pypi releases do not contain tests.

```suggestion
```
not worth a comment
