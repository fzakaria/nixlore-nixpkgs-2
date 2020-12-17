From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/uwsgi: run with capabilities instead of root
Date: Thu, 17 Dec 2020 18:30:58 +0000
Message-ID: <106082.rc545310735@nixpkgs.nixlore.dev>
In-Reply-To: <106082.rc541838301@nixpkgs.nixlore.dev>
References: <106082@nixpkgs.nixlore.dev> <106082.rc541838301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106082#discussion_r545310735
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2103.xml b/nixos/doc/manual/release-notes/rl-2103.xml
> @@ -168,6 +168,25 @@
>        <literal>/var/lib/powerdns</literal> to <literal>/run/pdns</literal>.
>      </para>
>     </listitem>
> +   <listitem>
> +    <para>
> +      The uWSGI server is now built with POSIX capabilities. As a consequence,

ping
