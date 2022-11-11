From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] refurb: init at 1.7.0
Date: Fri, 11 Nov 2022 10:25:52 +0000
Message-ID: <193309.rc1020088654@nixpkgs.nixlore.dev>
In-Reply-To: <193309.patch.7dafcde4520b@nixpkgs.nixlore.dev>
References: <193309@nixpkgs.nixlore.dev> <193309.patch.7dafcde4520b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193309#discussion_r1020088654
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/refurb/default.nix b/pkgs/development/tools/refurb/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +    tomli
> +    typing-extensions
> +  ];
> +
> +  checkInputs = with python3Packages; [
> +    pytest
> +    attrs
> +    black

```suggestion
    attrs
```
the build should fail with two pytests.
