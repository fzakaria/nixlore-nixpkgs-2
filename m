From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: convert rel notes to CommonMark
Date: Tue, 22 Jun 2021 16:02:42 +0000
Message-ID: <127134.rc656367851@nixpkgs.nixlore.dev>
In-Reply-To: <127134.rc656339885@nixpkgs.nixlore.dev>
References: <127134@nixpkgs.nixlore.dev> <127134.rc656339885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127134#discussion_r656367851
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/from_md/release-notes/rl-2003.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2003.section.xml
> @@ -0,0 +1,1497 @@
> [...]
> +          <listitem>
> +            <para>
> +              If you use <literal>postgresql</literal> and configured
> +              your synapse initially on <literal>19.09</literal> or
> +              older, you simply need to enable postgresql-support
> +              explicitly:
> +            </para>
> +            <programlisting language="bash">

I've also noticed that the translator is pretty lenient about this. But fortunately, this problem is:
1. transient (until transformation completed)
2. orthogonal (tooling issue: this is auto generated)
