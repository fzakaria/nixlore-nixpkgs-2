From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fvwm: add readline, fix man build, refactor fetch
Date: Thu, 08 Apr 2021 20:01:46 +0000
Message-ID: <118256.rc610056247@nixpkgs.nixlore.dev>
In-Reply-To: <118256.patch.402f6ee0963e@nixpkgs.nixlore.dev>
References: <118256@nixpkgs.nixlore.dev> <118256.patch.402f6ee0963e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118256#discussion_r610056247
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/fvwm/default.nix b/pkgs/applications/window-managers/fvwm/default.nix
> @@ -1,27 +1,38 @@
> [...]
> +    owner = "fvwmorg";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "14jwckhikc9n4h93m00pzjs7xm2j0dcsyzv3q5vbcnknp6p4w5dh";
>    };
>  
> -  nativeBuildInputs = [ pkg-config ];
> +  nativeBuildInputs = [ autoconf automake autoreconfHook pkg-config ];

```suggestion
  nativeBuildInputs = [ autoreconfHook pkg-config ];
```
