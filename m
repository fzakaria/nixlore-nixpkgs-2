From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] btc1: remove
Date: Wed, 04 Nov 2020 06:54:43 +0000
Message-ID: <102652.rc517129015@nixpkgs.nixlore.dev>
In-Reply-To: <102652.patch.dc0f5ed6d20b@nixpkgs.nixlore.dev>
References: <102652@nixpkgs.nixlore.dev> <102652.patch.dc0f5ed6d20b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102652#discussion_r517129015
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2103.xml b/nixos/doc/manual/release-notes/rl-2103.xml
> @@ -121,6 +121,11 @@
>        <literal>/var/lib/powerdns</literal> to <literal>/run/pdns</literal>.
>      </para>
>     </listitem>
> +   <listitem>
> +    <para>
> +    <package>btc1</package> package removed.

usually it's nice to say why in notes
```suggestion
    <package>btc1</package> has been abandoned upstream, and removed.
```
