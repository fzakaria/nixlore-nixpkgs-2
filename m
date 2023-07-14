From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] irrd: init at 4.3.0.post1
Date: Fri, 14 Jul 2023 18:29:08 +0000
Message-ID: <243459.rc1264026922@nixpkgs.nixlore.dev>
In-Reply-To: <243459.rc1264020154@nixpkgs.nixlore.dev>
References: <243459@nixpkgs.nixlore.dev> <243459.rc1264020154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243459#discussion_r1264026922
X-GitHub-Login: yu-re-ka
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

Does not work since there is another `redis` in scope (which is not the python redis but the redis server/cli)

`ERROR: Could not find a version that satisfies the requirement redis (from irrd) (from versions: none)`
