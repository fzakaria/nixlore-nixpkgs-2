From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/uwsgi: run with capabilities instead of root
Date: Sun, 13 Dec 2020 04:03:48 +0000
Message-ID: <106082.rc541838301@nixpkgs.nixlore.dev>
In-Reply-To: <106082.patch.3a17a9b05eec@nixpkgs.nixlore.dev>
References: <106082@nixpkgs.nixlore.dev> <106082.patch.3a17a9b05eec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106082#discussion_r541838301
X-GitHub-Login: Mic92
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

The first time I read this, I was a bit confused.
Capabilities are not standardized and Linux specific.

```suggestion
      The uWSGI server is now started with Linux capabilities instead of running as root. As a consequence,
```
