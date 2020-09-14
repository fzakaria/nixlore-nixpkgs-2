From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/postgresql: fix inaccurate docs for authentication
Date: Mon, 14 Sep 2020 03:08:47 +0000
Message-ID: <97622.rc487628475@nixpkgs.nixlore.dev>
In-Reply-To: <97622.patch.61e3acf682dc@nixpkgs.nixlore.dev>
References: <97622@nixpkgs.nixlore.dev> <97622.patch.61e3acf682dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97622#discussion_r487628475
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -69,11 +69,16 @@ in
> [...]
> +          <link xlink:href="https://www.postgresql.org/docs/current/auth-pg-hba-conf.html">
> +          PostgreSQL documentation for pg_hba.conf</link>
> +          for details on the expected format of this option. By default,
> +          peer based authentication will be used for users connecting
> +          via the Unix socket, and md5 password authentication will be
> +          used for users connecting via TCP. Any added rules will be
> +          inserted above the default rules. If you'd like to replace the
> +          default rules entirely, you can use `lib.mkForce` in your

```suggestion
          default rules entirely, you can use <function>lib.mkForce</function> in your
```
