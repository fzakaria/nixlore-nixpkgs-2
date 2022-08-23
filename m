From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perlPackages: Switch to SRI hashes, add `hash` support to bootstrap fetchurl, bump minimal nix version
Date: Tue, 23 Aug 2022 12:24:11 +0000
Message-ID: <187884.rc952548550@nixpkgs.nixlore.dev>
In-Reply-To: <187884.patch.0b3e7f063cdc@nixpkgs.nixlore.dev>
References: <187884@nixpkgs.nixlore.dev> <187884.patch.0b3e7f063cdc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187884#discussion_r952548550
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml
> @@ -255,6 +255,11 @@
>    <section xml:id="sec-release-22.11-incompatibilities">
>      <title>Backward Incompatibilities</title>
>      <itemizedlist>
> +      <listitem>
> +        <para>
> +          nixpkgs now requires nix 2.3 or newer to correctly evaluate

```suggestion
          Nixpkgs now requires Nix 2.3 or newer.
```
