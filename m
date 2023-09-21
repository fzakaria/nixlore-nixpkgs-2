From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] i3bar-river: init at 0.1.3
Date: Thu, 21 Sep 2023 22:53:09 +0000
Message-ID: <256425.rc1333673451@nixpkgs.nixlore.dev>
In-Reply-To: <256425.patch.f84c8cce4d13@nixpkgs.nixlore.dev>
References: <256425@nixpkgs.nixlore.dev> <256425.patch.f84c8cce4d13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256425#discussion_r1333673451
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/i3/i3bar-river/package.nix b/pkgs/by-name/i3/i3bar-river/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  buildInputs = [ glib pango ];
> +
> +  meta = with lib; {
> +    description = "A port of i3bar for river";
> +    homepage = "https://github.com/MaxVerevkin/i3bar-river";
> +    license = licenses.gpl3Only;
> +    mainProgram = "i3bar-river";
> +    platforms = platforms.unix;

```suggestion
    platforms = platforms.linux;
```

Does not build on darwin, hasn't tested BSDs.
