From: "Minion3665" <Minion3665@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] polymc,prismlauncher: replace PolyMC with PrismLauncher
Date: Tue, 18 Oct 2022 18:15:39 +0000
Message-ID: <196624.rc998567120@nixpkgs.nixlore.dev>
In-Reply-To: <196624.rc998560294@nixpkgs.nixlore.dev>
References: <196624@nixpkgs.nixlore.dev> <196624.rc998560294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196624#discussion_r998567120
X-GitHub-Login: Minion3665
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml
> @@ -1501,18 +1501,30 @@
> [...]
> +          maintainers. PrismLauncher removes all MultiMC branding and is
> +          aimed at providing proper 3rd party packages like the one
> +          contained in Nixpkgs. This change affects the data folder
> +          where game instances and other save and configuration files
> +          are stored. Users with existing installations should rename
>            <literal>~/.local/share/multimc</literal> to
> -          <literal>~/.local/share/polymc</literal>. The main config
> +          <literal>~/.local/share/PolyMC</literal>. The main config

XML files are auto-generated, let's talk in the markdown files
