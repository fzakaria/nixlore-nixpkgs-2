From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc/manual/stdenv: improve cmake documentation
Date: Thu, 12 Nov 2020 00:58:04 +0000
Message-ID: <103506.rc521748719@nixpkgs.nixlore.dev>
In-Reply-To: <103506.rc521696464@nixpkgs.nixlore.dev>
References: <103506@nixpkgs.nixlore.dev> <103506.rc521696464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103506#discussion_r521748719
X-GitHub-Login: jonringer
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

xlink:href might work though, as that will at least make the text a link. better than the anchor to nowhere at least
