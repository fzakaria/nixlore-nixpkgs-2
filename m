From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pixelnuke: init 2019-05-19
Date: Sat, 17 Apr 2021 14:24:12 +0000
Message-ID: <119709.rc615261100@nixpkgs.nixlore.dev>
In-Reply-To: <119709.patch.881f3f44429e@nixpkgs.nixlore.dev>
References: <119709@nixpkgs.nixlore.dev> <119709.patch.881f3f44429e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119709#discussion_r615261100
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/pixelnuke/default.nix b/pkgs/applications/graphics/pixelnuke/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    sha256 = "03dp0p00chy00njl4w02ahxqiwqpjsrvwg8j4yi4dgckkc3gbh40";
> +  };
> +
> +  buildInputs = [ libevent glew glfw ];
> +  buildPhase = ''
> +    cd pixelnuke
> +    make
> +  '';

```suggestion
  preBuild = ''
    cd pixelnuke
  '';
```
