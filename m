From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.wasabi: 0.7.1 -> 0.8.0
Date: Thu, 27 Aug 2020 13:51:41 +0000
Message-ID: <96464.rc478435177@nixpkgs.nixlore.dev>
In-Reply-To: <96464.patch.193c4fd470b6@nixpkgs.nixlore.dev>
References: <96464@nixpkgs.nixlore.dev> <96464.patch.193c4fd470b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96464#discussion_r478435177
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wasabi/default.nix b/pkgs/development/python-modules/wasabi/default.nix
> @@ -1,30 +1,25 @@
> [...]
> -  checkInputs = [
> -    pytest
> -  ];
> -
> -  checkPhase = ''
> -    pytest wasabi/tests
> -  '';
> +  nativeBuildInputs = [ pytestCheckHook ];

```suggestion
  checkInputs = [ pytestCheckHook ];
```
