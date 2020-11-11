From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc/manual/stdenv: improve cmake documentation
Date: Wed, 11 Nov 2020 23:42:33 +0000
Message-ID: <103506.rc521707569@nixpkgs.nixlore.dev>
In-Reply-To: <103506.patch.ccf5765381f4@nixpkgs.nixlore.dev>
References: <103506@nixpkgs.nixlore.dev> <103506.patch.ccf5765381f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103506#discussion_r521707569
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/stdenv.xml b/doc/stdenv/stdenv.xml
> @@ -2111,16 +2111,106 @@ postInstall = ''
> [...]
> +       </varlistentry>
> +       <varlistentry>
> +        <term>
> +         <varname>doCheck</varname>
> +        </term>
> +        <listitem>
> +         <para>
> +          Whether or not to also build ctest project.

It actually only disables building tests when `doCheck` is explicitly set to `false`. And we should probably link to the default `doCheck` definition.
