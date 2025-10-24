From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] GPU access in the sandbox
Date: Fri, 24 Oct 2025 04:27:20 +0000
Message-ID: <256230.rc2458819060@nixpkgs.nixlore.dev>
In-Reply-To: <256230.rc1362605998@nixpkgs.nixlore.dev>
References: <256230@nixpkgs.nixlore.dev> <256230.rc1362605998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256230#discussion_r2458819060
X-GitHub-Login: hacker1024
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

Also see: https://github.com/nix-community/infra/pull/1807#discussion_r2070205287
