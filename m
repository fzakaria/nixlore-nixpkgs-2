From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.sqlite-utils: init at 2.22
Date: Fri, 02 Oct 2020 15:53:22 +0000
Message-ID: <99359.rc498907110@nixpkgs.nixlore.dev>
In-Reply-To: <99359.patch.ff3dca56ede5@nixpkgs.nixlore.dev>
References: <99359@nixpkgs.nixlore.dev> <99359.patch.ff3dca56ede5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99359#discussion_r498907110
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sqlite-utils/default.nix b/pkgs/development/python-modules/sqlite-utils/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    pytest
> +    pytestrunner
> +    black
> +  ];
> +
> +  checkPhase = ''
> +    pytest
> +  '';

personal preference
```suggestion
  checkInputs = [
    pytestCheckHook
    pytestrunner
    black
  ];
```
