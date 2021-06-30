From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apio: init at 0.7.4
Date: Wed, 30 Jun 2021 01:39:09 +0000
Message-ID: <128547.rc661069712@nixpkgs.nixlore.dev>
In-Reply-To: <128547.patch.db7aa804f52a@nixpkgs.nixlore.dev>
References: <128547@nixpkgs.nixlore.dev> <128547.patch.db7aa804f52a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128547#discussion_r661069712
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/apio/default.nix b/pkgs/development/tools/misc/apio/default.nix
> @@ -0,0 +1,83 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "sha256-U1g5rvapklGtduvw0dOYUJpvE+KUHg6AYLFnjMRfOok=";
> +  };
> +
> +  patchPhase = ''
> +    runHook prePatch
> +
> +    substituteInPlace pyproject.toml \

```suggestion
  postPhase = ''
    substituteInPlace pyproject.toml \
```
