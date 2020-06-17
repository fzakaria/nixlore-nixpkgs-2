From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/dovecot2: turn `mailboxes`-option into an attr-set
Date: Wed, 17 Jun 2020 19:04:51 +0000
Message-ID: <89486.rc441770813@nixpkgs.nixlore.dev>
In-Reply-To: <89486.patch.e826a6ce03dc@nixpkgs.nixlore.dev>
References: <89486@nixpkgs.nixlore.dev> <89486.patch.e826a6ce03dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89486#discussion_r441770813
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2009.xml b/nixos/doc/manual/release-notes/rl-2009.xml
> @@ -614,6 +614,29 @@ systemd.services.nginx.serviceConfig.ReadWritePaths = [ "/var/www" ];
>       queued on the kernel side of the netlink socket.
>      </para>
>     </listitem>
> +   <listitem>
> +    <para>
> +     Specifying <link linkend="opt-services.dovecot2.mailboxes">mailboxes</link> in the <package>dovecot2</package>-module

```suggestion
     Specifying <link linkend="opt-services.dovecot2.mailboxes">mailboxes</link> in the <package>dovecot2</package> module
```
