From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] irrd: init at 4.3.0.post1
Date: Fri, 14 Jul 2023 18:30:43 +0000
Message-ID: <243459.rc1264028169@nixpkgs.nixlore.dev>
In-Reply-To: <243459.rc1264020154@nixpkgs.nixlore.dev>
References: <243459@nixpkgs.nixlore.dev> <243459.rc1264020154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243459#discussion_r1264028169
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/irrd/default.nix b/pkgs/servers/irrd/default.nix
> @@ -0,0 +1,156 @@
> [...]
> +    ordered-set
> +    beautifultable
> +    pyyaml
> +    datrie
> +    setproctitle
> +    python-daemon
> +    pid
> +    py.pkgs.redis

Oh, I thought the `with` statement would take precedence. I guess I don't know Nix well enough.
