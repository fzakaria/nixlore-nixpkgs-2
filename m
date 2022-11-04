From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix-daemon: default nix.settings.max-jobs to 1
Date: Fri, 04 Nov 2022 09:50:14 +0000
Message-ID: <199491.rc1013814760@nixpkgs.nixlore.dev>
In-Reply-To: <199491.patch.fe44ceaca8a5@nixpkgs.nixlore.dev>
References: <199491@nixpkgs.nixlore.dev> <199491.patch.fe44ceaca8a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199491#discussion_r1013814760
X-GitHub-Login: bjornfor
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

English is not my 1st language, but that part sound a bit odd to me. How about `[...] prevents accidentally overloading the system.`?
