From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/filesystems: switch to exfatprogs if applicable kernel
Date: Tue, 29 Jun 2021 12:27:00 +0000
Message-ID: <128624.rc660565541@nixpkgs.nixlore.dev>
In-Reply-To: <128624.patch.57b933a91166@nixpkgs.nixlore.dev>
References: <128624@nixpkgs.nixlore.dev> <128624.patch.57b933a91166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128624#discussion_r660565541
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/from_md/release-notes/rl-2111.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2111.section.xml
> @@ -331,6 +331,15 @@
>            release instead of the old 2.31.0 version.
>          </para>
>        </listitem>
> +      <listitem>
> +        <para>
> +          If <literal>exfat</literal> is included in
> +          <literal>boot.supportedFilesystems</literal> and using a
> +          kernel less than 5.7, the <literal>exfatprogs</literal>

```suggestion
          <literal>boot.supportedFilesystems</literal> and when using
          kernel 5.7 or later, the <literal>exfatprogs</literal>
```
