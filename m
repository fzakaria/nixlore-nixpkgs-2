From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Introduce `types.orderOf`
Date: Mon, 14 Sep 2020 14:59:11 +0000
Message-ID: <97392.rc488000083@nixpkgs.nixlore.dev>
In-Reply-To: <97392.patch.a4d99a3943a1@nixpkgs.nixlore.dev>
References: <97392@nixpkgs.nixlore.dev> <97392.patch.a4d99a3943a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97392#discussion_r488000083
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/option-types.xml b/nixos/doc/manual/development/option-types.xml
> @@ -360,6 +360,106 @@
> [...]
> +   <varlistentry>
> +    <term>
> +     <varname>types.orderOf</varname> {
> +      <replaceable>before</replaceable> ? a: b: false,
> +      <replaceable>elemType</replaceable> }
> +    </term>
> +    <listitem>
> +     <para>

The fact that types can produce a result that is of a very different shape is non-obvious but essential to the understanding of `orderOf`, so it seems like a good idea to briefly explain this aspect of `orderOf` first.
