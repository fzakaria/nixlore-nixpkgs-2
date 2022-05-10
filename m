From: "takeda" <takeda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.platformdirs: 2.5.1 -> 2.5.2
Date: Tue, 10 May 2022 23:48:57 +0000
Message-ID: <169926.rc869760534@nixpkgs.nixlore.dev>
In-Reply-To: <169926.rc868052624@nixpkgs.nixlore.dev>
References: <169926@nixpkgs.nixlore.dev> <169926.rc868052624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169926#discussion_r869760534
X-GitHub-Login: takeda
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

@SuperSandro2000 yes, looks like `hatch-vcs` is just a wrapper around `setuptools_scm` to make it work with hatch. @cpcloud confirmed that the variable still works.
