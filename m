From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] GPU access in the sandbox
Date: Wed, 01 Nov 2023 23:09:28 +0000
Message-ID: <256230.rc1379417213@nixpkgs.nixlore.dev>
In-Reply-To: <256230.rc1362605998@nixpkgs.nixlore.dev>
References: <256230@nixpkgs.nixlore.dev> <256230.rc1362605998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256230#discussion_r1379417213
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nix-required-mounts/main.py b/pkgs/by-name/ni/nix-required-mounts/main.py
> @@ -0,0 +1,121 @@
> [...]
> +
> +    if not Path(drv_path).exists():
> +        print(
> +            f"[E] {drv_path} doesn't exist."
> +            " This may happen with the remote builds."
> +            " Exiting the hook",
> +            file=stderr,
> +        )

It bugged me too much :-D https://github.com/NixOS/nix/issues/9272
