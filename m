From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] activitywatch: init at 0.12.2
Date: Wed, 26 Apr 2023 18:55:49 +0000
Message-ID: <202935.rc1178273514@nixpkgs.nixlore.dev>
In-Reply-To: <202935.patch.dc1834765273@nixpkgs.nixlore.dev>
References: <202935@nixpkgs.nixlore.dev> <202935.patch.dc1834765273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202935#discussion_r1178273514
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/timeslot/default.nix b/pkgs/development/python-modules/timeslot/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    poetry-core
> +  ];
> +
> +  nativeCheckInputs = [
> +    pytest
> +    pytest-cov

```suggestion
```
we don't want to generate coverage
