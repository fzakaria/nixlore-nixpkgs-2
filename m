From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nqptp: init at unstable-2022-09-12
Date: Fri, 02 Dec 2022 01:13:52 +0000
Message-ID: <203867.rc1037702254@nixpkgs.nixlore.dev>
In-Reply-To: <203867.patch.33c511a094f6@nixpkgs.nixlore.dev>
References: <203867@nixpkgs.nixlore.dev> <203867.patch.33c511a094f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203867#discussion_r1037702254
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/nqptp/default.nix b/pkgs/tools/networking/nqptp/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +, autoreconfHook
> +, pkg-config
> +}:
> +
> +with lib;
> +stdenv.mkDerivation rec {
> +  version = "1.1-dev-168-g3444047";
> +  pname = "nqptp";

```suggestion
  pname = "nqptp";
  version = "unstable-XXXX-XX-XX";
```
We don't do such version numbers. Please fill in the iso date.
