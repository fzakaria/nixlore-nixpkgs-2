From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] maintainers/scripts/update.nix: Increase type annotation coverage
Date: Thu, 20 Apr 2023 08:06:47 +0000
Message-ID: <227209.rc1172229513@nixpkgs.nixlore.dev>
In-Reply-To: <227209.patch.8a90d29db7c3@nixpkgs.nixlore.dev>
References: <227209@nixpkgs.nixlore.dev> <227209.patch.8a90d29db7c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227209#discussion_r1172229513
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/update.py b/maintainers/scripts/update.py
> @@ -12,80 +14,150 @@
> [...]
> +    ...
> +
> +async def check_subprocess_output(
> +    cmd: list[str],
> +    capture_stdout: bool = False,
> +    capture_stderr: bool = False,
> +    cwd: Optional[str] = None,
> +) -> Optional[bytes]:

This is too verbose for my taste. Maybe we should just have two different functions. Or redesign the function differently.
