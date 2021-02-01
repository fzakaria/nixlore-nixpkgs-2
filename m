From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tmux-mem-cpu-load: init at 3.4.0
Date: Mon, 01 Feb 2021 21:06:06 +0000
Message-ID: <111609.rc568139192@nixpkgs.nixlore.dev>
In-Reply-To: <111609.patch.e0a08e98c0bc@nixpkgs.nixlore.dev>
References: <111609@nixpkgs.nixlore.dev> <111609.patch.e0a08e98c0bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111609#discussion_r568139192
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/tmux-mem-cpu-load/default.nix b/pkgs/tools/misc/tmux-mem-cpu-load/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  buildInputs = [];
> +
> +  meta = with stdenv.lib; {
> +    description = "CPU, RAM, and load monitor for use with tmux";
> +    homepage = https://github.com/thewtex/tmux-mem-cpu-load;
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ thomasjm ];
> +    platforms = with platforms; linux ++ darwin ++ freebsd ++ openbsd ++ netbsd;

```suggestion
    platforms = platform.sall.
```
