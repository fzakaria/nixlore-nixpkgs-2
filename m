From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] nixos/manual: remove md-to-db.sh
Date: Wed, 08 Feb 2023 15:41:22 +0000
Message-ID: <215324.rc1100325665@nixpkgs.nixlore.dev>
In-Reply-To: <215324.patch.65d749c80b8d@nixpkgs.nixlore.dev>
References: <215324@nixpkgs.nixlore.dev> <215324.patch.65d749c80b8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215324#discussion_r1100325665
X-GitHub-Login: jtojnar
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

I would like it if footnotes were used more often but I agree that it should not block this work.
