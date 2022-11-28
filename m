From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shells/zsh: add zsh-histdb
Date: Mon, 28 Nov 2022 02:40:52 +0000
Message-ID: <203103.rc1033075068@nixpkgs.nixlore.dev>
In-Reply-To: <203103.patch.cc26422aa62f@nixpkgs.nixlore.dev>
References: <203103@nixpkgs.nixlore.dev> <203103.patch.cc26422aa62f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203103#discussion_r1033075068
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/zsh/zsh-histdb/default.nix b/pkgs/shells/zsh/zsh-histdb/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +       histdb-merge
> +
> +    # Migrations -- may grow in the future.
> +    install -D -t $out/share/zsh/plugins/histdb/db_migrations/ \
> +      db_migrations/0to2.sql
> +
> +    patchShebangs $out/share/zsh/plugins/histdb/histdb-migrate
> +    patchShebangs $out/share/zsh/plugins/histdb/histdb-merge

```suggestion
    patchShebangs $out/share/zsh/plugins/histdb/histdb-{migrate,merge}
```
