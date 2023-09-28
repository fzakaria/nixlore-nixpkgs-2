From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.qemu-qmp: init at 0.0.3
Date: Thu, 28 Sep 2023 14:41:09 +0000
Message-ID: <257530.rc1340265720@nixpkgs.nixlore.dev>
In-Reply-To: <257530.patch.9201646f2ed5@nixpkgs.nixlore.dev>
References: <257530@nixpkgs.nixlore.dev> <257530.patch.9201646f2ed5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257530#discussion_r1340265720
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qemu-qmp/default.nix b/pkgs/development/python-modules/qemu-qmp/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  src = fetchFromGitLab {
> +    owner = "qemu-project";
> +    repo = "python-qemu-qmp";
> +    rev = "v${version}";
> +    hash = "sha256-NOtBea81hv+swJyx8Mv2MIqoK4/K5vyMiN12hhDEpJY=";
> +  };
> +
> +  SETUPTOOLS_SCM_PRETEND_VERSION = version;

```suggestion
  env.SETUPTOOLS_SCM_PRETEND_VERSION = version;
```
