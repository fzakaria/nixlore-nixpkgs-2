From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/zfs: Fix boot.zfs.forceImportAll
Date: Wed, 11 Nov 2020 11:49:38 +0000
Message-ID: <95751.rc521303917@nixpkgs.nixlore.dev>
In-Reply-To: <95751.rc521067912@nixpkgs.nixlore.dev>
References: <95751@nixpkgs.nixlore.dev> <95751.rc521067912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95751#discussion_r521303917
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2103.xml b/nixos/doc/manual/release-notes/rl-2103.xml
> @@ -59,7 +59,13 @@
> [...]
>     <listitem>
> -    <para />
> +    <para>
> +      <link linkend="opt-boot.zfs.forceImportAll">boot.zfs.forceImportAll</link>
> +      previously did nothing, but has been fixed. However its default has been
> +      changed to <literal>false</literal> to preserve the existing default
> +      behaviour. If you have this explicitly set to <literal>true</literal>,
> +      please note that your non-root pools will now be force imported.

I agree with this. I'll merge once this is updated.
