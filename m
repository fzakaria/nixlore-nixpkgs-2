From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc/manual/stdenv: improve cmake documentation
Date: Thu, 12 Nov 2020 00:31:36 +0000
Message-ID: <103506.rc521733294@nixpkgs.nixlore.dev>
In-Reply-To: <103506.rc521695302@nixpkgs.nixlore.dev>
References: <103506@nixpkgs.nixlore.dev> <103506.rc521695302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103506#discussion_r521733294
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/stdenv.xml b/doc/stdenv/stdenv.xml
> @@ -2111,16 +2111,106 @@ postInstall = ''
> [...]
> +       <title>Variables controlling CMake</title>
> +       <varlistentry>
> +        <term>
> +         <varname>cmakeFlags</varname>
> +        </term>
> +        <listitem>
> +         <para>
> +          Flags passed to cmake. <literal>cmakeFlags = "-DBUILD_SHARED_LIB=ON -DENABLE_LTO=ON";</literal>

The reason for existence of `cmakeFlagsArray`, see https://github.com/NixOS/nixpkgs/pull/103506#discussion_r521705260
