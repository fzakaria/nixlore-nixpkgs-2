From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chiaki4deck: init at 1.3.3
Date: Sat, 15 Jul 2023 21:41:27 +0000
Message-ID: <241576.rc1264566125@nixpkgs.nixlore.dev>
In-Reply-To: <241576.patch.66688cb7a13f@nixpkgs.nixlore.dev>
References: <241576@nixpkgs.nixlore.dev> <241576.patch.66688cb7a13f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241576#discussion_r1264566125
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/chiaki4deck/default.nix b/pkgs/games/chiaki4deck/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    cmake
> +    pkg-config
> +    protobuf
> +    python3Packages.protobuf
> +    python3Packages.python
> +    python3Packages.setuptools

We probably want to build a python env

```suggestion
    python3
    python3.pkgs.protobuf
    python3.pkgs.setuptools
```
