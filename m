From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] irrd: init at 4.3.0.post1
Date: Sat, 15 Jul 2023 23:39:15 +0000
Message-ID: <243459.rc1264584411@nixpkgs.nixlore.dev>
In-Reply-To: <243459.patch.fd18043cc185@nixpkgs.nixlore.dev>
References: <243459@nixpkgs.nixlore.dev> <243459.patch.fd18043cc185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243459#discussion_r1264584411
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/misc/irrd/default.nix b/pkgs/servers/misc/irrd/default.nix
> @@ -0,0 +1,150 @@
> [...]
> +    ordered-set
> +    beautifultable
> +    pyyaml
> +    datrie
> +    setproctitle
> +    python-daemon
> +    pid
> +    py.pkgs.redis

```suggestion
    redis
```

Should be sufficient, due to `with py.pkgs;`.
