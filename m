From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mautrix-facebook: init at 0.3.1
Date: Fri, 10 Sep 2021 15:11:08 +0000
Message-ID: <136716.rc706262108@nixpkgs.nixlore.dev>
In-Reply-To: <136716.patch.33bbe582996d@nixpkgs.nixlore.dev>
References: <136716@nixpkgs.nixlore.dev> <136716.patch.33bbe582996d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136716#discussion_r706262108
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mautrix-facebook/default.nix b/pkgs/servers/mautrix-facebook/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +    unpaddedbase64
> +    yarl
> +  ] ++ lib.optional enableSystemd systemd;
> +
> +  doCheck = false;
> +
> +  prePatch = ''
> +    sed -ie 's/^asyncpg.*/asyncpg>=0.20/' requirements.txt

Is it possible to be a little more precise here? or make a PR for upstream?
