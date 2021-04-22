From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pixelnuke: init 2019-05-19
Date: Thu, 22 Apr 2021 08:52:20 +0000
Message-ID: <119709.rc618209946@nixpkgs.nixlore.dev>
In-Reply-To: <119709.patch.881f3f44429e@nixpkgs.nixlore.dev>
References: <119709@nixpkgs.nixlore.dev> <119709.patch.881f3f44429e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119709#discussion_r618209946
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/pixelnuke/default.nix b/pkgs/applications/graphics/pixelnuke/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    owner = "defnull";
> +    repo = "pixelflut";
> +    rev = "3458157a242ba1789de7ce308480f4e1cbacc916";
> +    sha256 = "03dp0p00chy00njl4w02ahxqiwqpjsrvwg8j4yi4dgckkc3gbh40";
> +  };
> +
> +  buildInputs = [ libevent glew glfw ];
> +  sourceRoot = "source/pixelnuke";

You could put another newline between these two.

```suggestion
  sourceRoot = "source/pixelnuke";

  buildInputs = [ libevent glew glfw ];
```

But it's not really important to me.
