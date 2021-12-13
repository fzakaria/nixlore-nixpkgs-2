From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fbmark: init at 0.3
Date: Mon, 13 Dec 2021 19:50:06 +0000
Message-ID: <150584.rc768071917@nixpkgs.nixlore.dev>
In-Reply-To: <150584.patch.dee0a18b6dfd@nixpkgs.nixlore.dev>
References: <150584@nixpkgs.nixlore.dev> <150584.patch.dee0a18b6dfd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150584#discussion_r768071917
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/fbmark/default.nix b/pkgs/tools/misc/fbmark/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  };
> +
> +  makeFlags = [ "PREFIX=$(out)" ];
> +
> +  meta = with lib; {
> +    description = "Linux Framebuffer Benchmark";
> +    homepage = "https://github.com/caramelli/fbmark";
> +    license = licenses.gpl3Only;

```suggestion
    license = licenses.gpl3Plus;
```
