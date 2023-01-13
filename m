From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] home-assistant: Add matter support
Date: Fri, 13 Jan 2023 21:19:20 +0000
Message-ID: <210297.rc1070071315@nixpkgs.nixlore.dev>
In-Reply-To: <210297.patch.b2a31645aad4@nixpkgs.nixlore.dev>
References: <210297@nixpkgs.nixlore.dev> <210297.patch.b2a31645aad4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210297#discussion_r1070071315
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-matter-server/default.nix b/pkgs/development/python-modules/python-matter-server/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +  passthru.optional-dependencies = {
> +    server = [
> +      home-assistant-chip-core
> +    ];
> +  };
> +
> +  checkInputs = [
> +    pytest

```suggestion
```
already included in pytestCheckHook
