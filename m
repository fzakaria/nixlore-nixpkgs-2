From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/mandoc: init; nixos/documentation: refactor
Date: Wed, 29 Dec 2021 17:29:40 +0000
Message-ID: <139333.rc776428175@nixpkgs.nixlore.dev>
In-Reply-To: <139333.rc756260853@nixpkgs.nixlore.dev>
References: <139333@nixpkgs.nixlore.dev> <139333.rc756260853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139333#discussion_r776428175
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml
> @@ -24,8 +24,22 @@
> [...]
> -    </para>
> +    <itemizedlist spacing="compact">
> +      <listitem>
> +        <para>
> +          <literal>documentation.man</literal> has been refactored to
> +          support choosing a man implementation other than GNU’s
> +          <literal>man-db</literal>. This required a backwards
> +          compatibility:

Fixed
