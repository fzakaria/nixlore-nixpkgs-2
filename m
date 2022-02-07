From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python39Packages.spectral-cube: fix version number
Date: Mon, 07 Feb 2022 03:01:14 +0000
Message-ID: <158434.rc800287522@nixpkgs.nixlore.dev>
In-Reply-To: <158434.patch.66a696d4a5ce@nixpkgs.nixlore.dev>
References: <158434@nixpkgs.nixlore.dev> <158434.patch.66a696d4a5ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158434#discussion_r800287522
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/spectral-cube/default.nix b/pkgs/development/python-modules/spectral-cube/default.nix
> @@ -24,6 +25,12 @@ buildPythonPackage rec {
>      sha256 = "1c0pp82wgl680w2vcwlrrz46sy83z1qs74w5bd691wg0512hv2jx";
>    };
>  
> +  SETUPTOOLS_SCM_PRETEND_VERSION = "${version}";

```suggestion
  SETUPTOOLS_SCM_PRETEND_VERSION = version;
```
