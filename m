From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vaultwarden: update to 1.21.0, rename from bitwarden_rs
Date: Wed, 09 Jun 2021 08:44:45 +0000
Message-ID: <126187.rc648096798@nixpkgs.nixlore.dev>
In-Reply-To: <126187.rc647872960@nixpkgs.nixlore.dev>
References: <126187@nixpkgs.nixlore.dev> <126187.rc647872960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126187#discussion_r648096798
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/from_md/release-notes/rl-2111.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2111.section.xml
> @@ -75,7 +75,13 @@
> [...]
>    <section xml:id="other-notable-changes">
>      <title>Other Notable Changes</title>
> -    <para>
> -    </para>
> +    <itemizedlist spacing="compact">
> +      <listitem>
> +        <para>
> +          The <literal>bitwarden_rs</literal> packages and modules were

Nope, systemd will automatically change the ownership of `StateDirectory` to the user that owns the service, so we're good here.
