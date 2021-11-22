From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rsyscall: init at 0.0.3
Date: Mon, 22 Nov 2021 14:49:55 +0000
Message-ID: <145809.rc754349300@nixpkgs.nixlore.dev>
In-Reply-To: <145809.patch.14621240e6ca@nixpkgs.nixlore.dev>
References: <145809@nixpkgs.nixlore.dev> <145809.patch.14621240e6ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145809#discussion_r754349300
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rsyscall/default.nix b/pkgs/development/python-modules/rsyscall/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +    "openssh" openssh
> +    "coreutils" coreutils
> +  ];
> +
> +  checkInputs = with pythonPackages; [
> +    pytest
> +    pydocstyle
> +    mypy

```suggestion
```
we don't need to lint the code. We want to run tests which make sure it actually works.
