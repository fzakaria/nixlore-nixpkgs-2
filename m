From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix-daemon: default nix.settings.max-jobs to 1
Date: Fri, 04 Nov 2022 15:57:04 +0000
Message-ID: <199491.rc1014207100@nixpkgs.nixlore.dev>
In-Reply-To: <199491.rc1013814760@nixpkgs.nixlore.dev>
References: <199491@nixpkgs.nixlore.dev> <199491.rc1013814760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199491#discussion_r1014207100
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml
> @@ -806,6 +806,23 @@
> [...]
>          </para>
>        </listitem>
> +      <listitem>
> +        <para>
> +          The NixOS option <literal>nix.settings.max-jobs</literal> has
> +          been changed from auto to 1. This default is the same as
> +          documented in manpage for nix.conf and it prevents
> +          administrator from high loads.

I removed the second part of the sentence.
