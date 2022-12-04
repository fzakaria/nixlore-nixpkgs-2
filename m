From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim-full: rename from vim_configurable
Date: Sun, 04 Dec 2022 23:00:59 +0000
Message-ID: <204438.rc1039045388@nixpkgs.nixlore.dev>
In-Reply-To: <204438.patch.4e5ebcc3ed1d@nixpkgs.nixlore.dev>
References: <204438@nixpkgs.nixlore.dev> <204438.patch.4e5ebcc3ed1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204438#discussion_r1039045388
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/from_md/release-notes/rl-2305.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2305.section.xml
> @@ -128,6 +128,17 @@
> [...]
> +        <para>
> +          <literal>vim_configurable</literal> has been renamed to
> +          <literal>vim-full</literal> to avoid confusion:
> +          <literal>vim-full</literal>’s build-time features are
> +          configurable, but both <literal>vim</literal> and
> +          <literal>vim-full</literal> are
> +          <emphasis>customizable</emphasis> (in the sense of user
> +          configuration).

maybe append `i.e, .vimrc ` ?
