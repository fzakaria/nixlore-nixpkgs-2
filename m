From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildMix: fix: initial try
Date: Mon, 22 Mar 2021 02:03:54 +0000
Message-ID: <112477.rc598383151@nixpkgs.nixlore.dev>
In-Reply-To: <112477.patch.481832b32db4@nixpkgs.nixlore.dev>
References: <112477@nixpkgs.nixlore.dev> <112477.patch.481832b32db4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112477#discussion_r598383151
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/beam.section.md b/doc/languages-frameworks/beam.section.md
> @@ -79,6 +219,71 @@ mkShell {
> [...]
> +initializing the project will require the following steps
>  
> -Using a `shell.nix` as described (see <xref linkend="creating-a-shell"/>) should just work.
> +- create the db directory `initdb ./db` (inside your mix project folder)
> +- create the postgres user `createuser postgres -ds`
> +- create the db `createdb db`
> +- start the postgres instance `pg_ctl -l "$PGDATA/server.log" start`
> +- add the `/db` folder to your .gitignore

```suggestion
- add the `/db` folder to your `.gitignore`
```
