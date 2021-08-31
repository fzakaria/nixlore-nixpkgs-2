From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nextcloud: add some notes for `Error: Command "upgrade" is not defined.`
Date: Tue, 31 Aug 2021 15:36:31 +0000
Message-ID: <135958.rc699446220@nixpkgs.nixlore.dev>
In-Reply-To: <135958.patch.767bb4e4bbb9@nixpkgs.nixlore.dev>
References: <135958@nixpkgs.nixlore.dev> <135958.patch.767bb4e4bbb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135958#discussion_r699446220
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.xml b/nixos/modules/services/web-apps/nextcloud.xml
> @@ -84,47 +84,93 @@
> [...]
> +     of the installation via <command>journalctl -u nextcloud-setup</command> and try to fix
> +     the underlying issue.
> +    </para>
> +    <itemizedlist>
> +     <listitem>
> +      <para>
> +       If this occurs on an <emphasis>existing</emphasis> setup, this is most likely because
> +       the maintenance-mode is active. It can be deactivated by running

```suggestion
       the maintenance mode is active. It can be deactivated by running
```
