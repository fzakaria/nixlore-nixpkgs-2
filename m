From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Update liquidsoap to 2.0.5
Date: Mon, 07 Feb 2022 10:45:06 +0000
Message-ID: <140777.rc800527817@nixpkgs.nixlore.dev>
In-Reply-To: <140777@nixpkgs.nixlore.dev>
References: <140777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140777#discussion_r800527817
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ffmpeg/ffmpeg-swscale.nix b/pkgs/development/ocaml-modules/ffmpeg/ffmpeg-swscale.nix
> @@ -0,0 +1,21 @@
> [...]
> +
> +  doCheck = true;
> +
> +  meta = ffmpeg-base.meta // {
> +    description = "Bindings for the ffmpeg swscale library";
> +  };
> +
> +}

```suggestion
  };
}
```
