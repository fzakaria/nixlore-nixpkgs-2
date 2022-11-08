From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bbin: init at 0.1.4
Date: Tue, 08 Nov 2022 14:16:30 +0000
Message-ID: <200195.rc1016689038@nixpkgs.nixlore.dev>
In-Reply-To: <200195.patch.bc2eeb02ab82@nixpkgs.nixlore.dev>
References: <200195@nixpkgs.nixlore.dev> <200195.patch.bc2eeb02ab82@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200195#discussion_r1016689038
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/bbin/default.nix b/pkgs/development/tools/bbin/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    repo = "bbin";
> +    rev = "v${version}";
> +    sha256 = "sha256-Oo6YF+uxcUG26Pz1X5uzPE/Hsx0UToOErZ2oUiKuZyI=";
> +  };
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  dontBuild = true;

`dontConfigure` too:


```suggestion
  dontConfigure = true;
  dontBuild = true;
```
