From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] nixos/manual: remove md-to-db.sh
Date: Wed, 08 Feb 2023 15:44:45 +0000
Message-ID: <215324.rc1100330091@nixpkgs.nixlore.dev>
In-Reply-To: <215324.rc1100325665@nixpkgs.nixlore.dev>
References: <215324@nixpkgs.nixlore.dev> <215324.rc1100325665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215324#discussion_r1100330091
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/configuration/modularity.section.md b/nixos/doc/manual/configuration/modularity.section.md
> @@ -67,7 +67,13 @@ When using multiple modules, you may need to access configuration values
>  defined in other modules. This is what the `config` function argument is
>  for: it contains the complete, merged system configuration. That is,
>  `config` is the result of combining the configurations returned by every
> -module [^1] . For example, here is a module that adds some packages to
> +module. (If you're wondering how it's possible that the (indirect) *result*

we're open to adding support for footnotes if there's the wish to keep them. we'll definitely have to add them if we ever decide to render the nixpkgs manual with nixos-render-docs, but this single occurences that's mostly a quip didn't justify the effort just yet.
