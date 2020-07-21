From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] udpt: 2017-09-27 -> 3.1.1
Date: Tue, 21 Jul 2020 17:05:46 +0000
Message-ID: <93586.rc458253721@nixpkgs.nixlore.dev>
In-Reply-To: <93586.rc458053996@nixpkgs.nixlore.dev>
References: <93586@nixpkgs.nixlore.dev> <93586.rc458053996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93586#discussion_r458253721
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2009.xml b/nixos/doc/manual/release-notes/rl-2009.xml
> @@ -525,6 +525,14 @@ systemd.services.nginx.serviceConfig.ReadWritePaths = [ "/var/www" ];
> [...]
>      </para>
>     </listitem>
> +   <listitem>
> +    <para>
> +      <literal>udpt</literal> experienced a complete rewrite from C++ to rust. The configuration format changed from ini to toml.
> +      The new configuration documentation can be found at
> +      <link xlink:href="https://naim94a.github.io/udpt/config.html">the official website</link> and example
> +      configuration is packaged in <literal>${udpt}/usr/lib/udpt/udpt.toml</literal>.

I agree, is there a convention which files go where? Upstream uses `/usr/src` which didn't really convince me as well :)
