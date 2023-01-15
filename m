From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chia-dev-tools: init at 1.1.4
Date: Sun, 15 Jan 2023 17:33:04 +0000
Message-ID: <210765.rc1070650790@nixpkgs.nixlore.dev>
In-Reply-To: <210765.patch.23d63549dfbd@nixpkgs.nixlore.dev>
References: <210765@nixpkgs.nixlore.dev> <210765.patch.23d63549dfbd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210765#discussion_r1070650790
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/chia-dev-tools/default.nix b/pkgs/applications/blockchains/chia-dev-tools/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +  ];
> +
> +  # give a hint to setuptools-scm on package version
> +  SETUPTOOLS_SCM_PRETEND_VERSION = "v${version}";
> +
> +  propagatedBuildInputs = with python3Packages; [
> +    (toPythonModule chia)
> +    pytest

```suggestion
```
pytest is included in pytestCheckHook already and should be convention never be propagated
