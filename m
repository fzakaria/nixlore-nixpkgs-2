From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc/manual/stdenv: improve cmake documentation
Date: Wed, 11 Nov 2020 23:28:49 +0000
Message-ID: <103506.rc521700808@nixpkgs.nixlore.dev>
In-Reply-To: <103506.patch.ccf5765381f4@nixpkgs.nixlore.dev>
References: <103506@nixpkgs.nixlore.dev> <103506.patch.ccf5765381f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103506#discussion_r521700808
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/stdenv.xml b/doc/stdenv/stdenv.xml
> @@ -2111,16 +2111,106 @@ postInstall = ''
> [...]
> +cd build
> +cmake ..</programlisting>
>        </para>
> +      <variablelist>
> +       <title>Variables controlling CMake</title>
> +       <varlistentry>
> +        <term>
> +         <varname>cmakeFlags</varname>

It might be also nice to add anchors to the individual variables – I did that for most of stdenv in 3f2b7beaf337818ea77014c6d89d84926b4ed463 but somehow missed Meson, which was annoying when I wanted to link it recently.
