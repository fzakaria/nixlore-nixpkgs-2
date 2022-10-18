From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] polymc,prismlauncher: replace PolyMC with PrismLauncher
Date: Tue, 18 Oct 2022 18:08:05 +0000
Message-ID: <196624.rc998560666@nixpkgs.nixlore.dev>
In-Reply-To: <196624.patch.fcbbc69f132e@nixpkgs.nixlore.dev>
References: <196624@nixpkgs.nixlore.dev> <196624.patch.fcbbc69f132e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196624#discussion_r998560666
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml
> @@ -1501,18 +1501,30 @@
> [...]
> +          are stored. Users with existing installations should rename
>            <literal>~/.local/share/multimc</literal> to
> -          <literal>~/.local/share/polymc</literal>. The main config
> +          <literal>~/.local/share/PolyMC</literal>. The main config
>            file’s path has also moved from
>            <literal>~/.local/share/multimc/multimc.cfg</literal> to
> -          <literal>~/.local/share/polymc/polymc.cfg</literal>.
> +          <literal>~/.local/share/PolyMC/prismlauncher.cfg</literal>.

```suggestion
          <literal>~/.local/share/PrismLauncher/prismlauncher.cfg</literal>.
```
