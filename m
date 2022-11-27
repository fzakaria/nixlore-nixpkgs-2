From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] steamos-devkit: init at 0.20221101
Date: Sun, 27 Nov 2022 20:17:09 +0000
Message-ID: <201671.rc1033003871@nixpkgs.nixlore.dev>
In-Reply-To: <201671.patch.c7094d2c9c0a@nixpkgs.nixlore.dev>
References: <201671@nixpkgs.nixlore.dev> <201671.patch.c7094d2c9c0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201671#discussion_r1033003871
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/signalslot/default.nix b/pkgs/development/python-modules/signalslot/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    six
> +    weakrefmethod
> +  ];
> +
> +  checkInputs = [
> +    eventlet
> +    mock
> +    pytest

```suggestion
    pytestCheckHook
```
