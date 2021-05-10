From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] chia: init at 1.1.5
Date: Mon, 10 May 2021 23:26:23 +0000
Message-ID: <122324.rc629745000@nixpkgs.nixlore.dev>
In-Reply-To: <122324.patch.4a862c8ce1dc@nixpkgs.nixlore.dev>
References: <122324@nixpkgs.nixlore.dev> <122324.patch.4a862c8ce1dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122324#discussion_r629745000
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/blspy/default.nix b/pkgs/development/python-modules/blspy/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +        hash = "sha256-tsSZTcssl8t7Nqdex4BesgQ+ACPgTdtHnJFvS9josN0=";
> +      };
> +    })
> +  ];
> +
> +  nativeBuildInputs = [
> +    cmake
> +    setuptools_scm

please use canonical attr name
```suggestion
    setuptools-scm
```
