From: "eliasp" <eliasp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/restic: correct location of cache directory
Date: Fri, 29 Jan 2021 23:43:03 +0000
Message-ID: <99579.rc567152604@nixpkgs.nixlore.dev>
In-Reply-To: <99579.rc566517118@nixpkgs.nixlore.dev>
References: <99579@nixpkgs.nixlore.dev> <99579.rc566517118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99579#discussion_r567152604
X-GitHub-Login: eliasp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2103.xml b/nixos/doc/manual/release-notes/rl-2103.xml
> @@ -653,6 +653,11 @@ self: super:
>       The <varname>platform</varname> grouping of these things never meant anything, and was just a historial/implementation artifact that was overdue removal.
>      </para>
>     </listitem>
> +   <listitem>
> +    <para>
> +     <varname>services.restic</varname> uses now a dedicated cache directory per backup defined in <varname>services.restic.backups</varname>. The old global cache directory <literal>/root/.cache/restic</literal> is now unused and can be removed to free up disk space.

Thank you. Applied locally + pushed.
