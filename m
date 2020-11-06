From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plater: init at 2020-07-30
Date: Fri, 06 Nov 2020 11:39:43 +0000
Message-ID: <102995.rc518697500@nixpkgs.nixlore.dev>
In-Reply-To: <102995.patch.5cd0d6d710d1@nixpkgs.nixlore.dev>
References: <102995@nixpkgs.nixlore.dev> <102995.patch.5cd0d6d710d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102995#discussion_r518697500
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/plater/default.nix b/pkgs/applications/misc/plater/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    owner = "Rhoban";
> +    repo = "Plater";
> +    rev = "f8de6d038f95a9edebfcfe142c8e9783697d5b47";
> +    sha256 = "0r20mbzd16zv1aiadjqdy7z6sp09rr6lgfxhvir4ll3cpakkynr4";
> +  };
> +
> +  nativeBuildInputs = [ cmake qt5.wrapQtAppsHook ];
> +  buildInputs = [ libGLU qt5.qtbase ];

```suggestion
  buildInputs = [ libGLU qtbase ];
```
