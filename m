From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc/manual/stdenv: improve cmake documentation
Date: Thu, 12 Nov 2020 01:12:31 +0000
Message-ID: <103506.rc521756082@nixpkgs.nixlore.dev>
In-Reply-To: <103506.rc521696464@nixpkgs.nixlore.dev>
References: <103506@nixpkgs.nixlore.dev> <103506.rc521696464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103506#discussion_r521756082
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/stdenv.xml b/doc/stdenv/stdenv.xml
> @@ -2111,16 +2111,106 @@ postInstall = ''
>        </para>
>       </listitem>
>      </varlistentry>
> +
>      <varlistentry>
>       <term>
> -      cmake
> +      <anchor xml:id="cmake"/>

Oh, right, we do not have that. Maybe I could try to write a XSL transformation later but not sure if it is worth the effort with impending markdownification. For now, I just use developer tools to get the anchor links. And there are probably browser extensions that can make it easier too,
