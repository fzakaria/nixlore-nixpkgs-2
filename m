From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mariadb: 10.4.15 -> 10.5.8
Date: Thu, 07 Jan 2021 19:54:26 +0000
Message-ID: <91944.rc553554313@nixpkgs.nixlore.dev>
In-Reply-To: <91944.patch.91e580397ee2@nixpkgs.nixlore.dev>
References: <91944@nixpkgs.nixlore.dev> <91944.patch.91e580397ee2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91944#discussion_r553554313
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2103.xml b/nixos/doc/manual/release-notes/rl-2103.xml
> @@ -215,6 +215,22 @@
> [...]
> +     <link xlink:href="https://mariadb.com/kb/en/upgrading-from-mariadb-104-to-mariadb-105/#incompatible-changes-between-104-and-105">
> +     Incompatible Changes Between 10.4 and 10.5</link>.
> +     After the upgrade you will need to run <literal>mysql_upgrade</literal>.
> +    </para>
> +   </listitem>
> +   <listitem>
> +    <para>
> +     The TokuDB storage engine dropped in <package>mariadb</package> 10.5 and removed in <package>mariadb</package> 10.6.

```suggestion
     The TokuDB storage engine deprecated in <package>mariadb</package> 10.5 and removed in <package>mariadb</package> 10.6.
```
