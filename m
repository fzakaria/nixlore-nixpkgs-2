From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dendrite: rename http(s)Port to http(s)Address
Date: Tue, 15 Mar 2022 06:00:17 +0000
Message-ID: <163772.rc826606179@nixpkgs.nixlore.dev>
In-Reply-To: <163772.patch.1912ead1058a@nixpkgs.nixlore.dev>
References: <163772@nixpkgs.nixlore.dev> <163772.patch.1912ead1058a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163772#discussion_r826606179
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml
> @@ -1279,6 +1279,15 @@
>            Plugins are automatically repackaged using autoPatchelf.
>          </para>
>        </listitem>
> +      <listitem>
> +        <para>
> +          <literal>services.dendrite.httpPort</literal> and
> +          <literal>services.dendrite.httpsPort</literal> has been

has -> have
