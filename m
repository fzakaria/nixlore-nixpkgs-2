From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Remove ancient unfree bitmap fonts from fonts.defaultXFonts
Date: Mon, 14 Mar 2022 07:23:39 +0000
Message-ID: <164050.rc825649906@nixpkgs.nixlore.dev>
In-Reply-To: <164050.patch.5ac5bed4b4b0@nixpkgs.nixlore.dev>
References: <164050@nixpkgs.nixlore.dev> <164050.patch.5ac5bed4b4b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164050#discussion_r825649906
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml
> @@ -404,6 +404,24 @@
> [...]
> +        <para>
> +          <literal>fonts.fonts</literal> no longer includes ancient
> +          bitmap fonts when both
> +          <literal>config.services.xserver.enable</literal> and
> +          <literal>config.nixpkgs.config.allowUnfree</literal> are
> +          enabled. If you still want these fonts, use:
> +        </para>
> +        <programlisting language="bash">

why bash?
