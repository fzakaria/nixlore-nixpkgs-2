From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] tt-rss: 2021-01-29 -> 2021-06-23 and modules/tt-rss: updated config.php creation
Date: Mon, 26 Jul 2021 18:27:20 +0000
Message-ID: <128141.rc676844047@nixpkgs.nixlore.dev>
In-Reply-To: <128141.patch.7aa2bf302ae5@nixpkgs.nixlore.dev>
References: <128141@nixpkgs.nixlore.dev> <128141.patch.7aa2bf302ae5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128141#discussion_r676844047
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/from_md/release-notes/rl-2111.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2111.section.xml
> @@ -555,6 +555,14 @@
>            6.0.0 to 9.0.0
>          </para>
>        </listitem>
> +      <listitem>
> +        <para>
> +          <literal>tt-rss</literal> was upgraded to the commit on
> +          2021-06-21, which has breaking changes, see
> +          <link xlink:href="https://community.tt-rss.org/t/rip-config-php-hello-classes-config-php/4337">this

It would be nice to be more specific about what adaptations must be done. I'm thinking about something like "If you use `services.ttrss.extraConfig` you should migrate to `putenv` style configuration. See this discourse post for details."
