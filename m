From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zfs: add latestCompatibleLinuxPackages option
Date: Wed, 04 Aug 2021 19:20:09 +0000
Message-ID: <126980.rc682894000@nixpkgs.nixlore.dev>
In-Reply-To: <126980.patch.fd7dcd2cf4ad@nixpkgs.nixlore.dev>
References: <126980@nixpkgs.nixlore.dev> <126980.patch.fd7dcd2cf4ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126980#discussion_r682894000
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/from_md/release-notes/rl-2111.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2111.section.xml
> @@ -617,6 +617,15 @@
>            be removed in 22.05.
>          </para>
>        </listitem>
> +      <listitem>
> +        <para>
> +          Zfs: <literal>latestCompatibleLinuxPackges</literal> is now
> +          exported on the zfs package. One can use
> +          <literal>boot.kernelPackages = config.boot.zfs.package.latestCompatibleLinuxPackges;</literal>

`latestCompatibleLinuxPackages`
