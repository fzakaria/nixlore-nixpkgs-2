From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.platformdirs: 2.5.1 -> 2.5.2
Date: Mon, 09 May 2022 14:04:09 +0000
Message-ID: <169926.rc868052624@nixpkgs.nixlore.dev>
In-Reply-To: <169926.patch.e63edadf368a@nixpkgs.nixlore.dev>
References: <169926@nixpkgs.nixlore.dev> <169926.patch.e63edadf368a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169926#discussion_r868052624
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/platformdirs/default.nix b/pkgs/development/python-modules/platformdirs/default.nix
> @@ -2,31 +2,32 @@
> [...]
>      owner = pname;
>      repo = pname;
>      rev = version;
> -    sha256 = "sha256-z6WIwTWLlc/chNRxt3dqqa/IxYj1BBTcQ6OcfliHrvA=";
> +    sha256 = "sha256-c7gGgqOUVYA6wYU4+nQsYYw4Gn+DpMoIq2nP8nEdPcg=";
>    };
>  
>    SETUPTOOLS_SCM_PRETEND_VERSION = version;

```suggestion
```
Please check that the version is not 0.0.0 in the directory structure.
