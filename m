From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Spark: init module
Date: Sun, 12 Sep 2021 15:29:11 +0000
Message-ID: <137429.rc706854179@nixpkgs.nixlore.dev>
In-Reply-To: <137429.rc706826454@nixpkgs.nixlore.dev>
References: <137429@nixpkgs.nixlore.dev> <137429.rc706826454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137429#discussion_r706854179
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/from_md/release-notes/rl-2111.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2111.section.xml
> @@ -37,6 +37,11 @@
>            PostgreSQL now defaults to major version 13.
>          </para>
>        </listitem>
> +      <listitem>
> +        <para>
> +          spark now defaults to spark 3, updated from 2.

There is a migration guide over at https://spark.apache.org/docs/latest/core-migration-guide.html#upgrading-from-core-24-to-30
I'll add this to the release notes.
