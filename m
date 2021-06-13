From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nyxt: fix darwin build
Date: Sun, 13 Jun 2021 16:01:57 +0000
Message-ID: <126082.rc650545498@nixpkgs.nixlore.dev>
In-Reply-To: <126082.rc647567751@nixpkgs.nixlore.dev>
References: <126082@nixpkgs.nixlore.dev> <126082.rc647567751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126082#discussion_r650545498
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/from_md/release-notes/rl-2111.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2111.section.xml
> @@ -64,6 +64,12 @@
> [...]
>          </para>
>        </listitem>
> +      <listitem>
> +        <para>
> +          <literal>lispPackages.nyxt</literal> has been renamed to
> +          <literal>lispPackages.nyxt-unwrapped</literal>
> +        </para>
> +      </listitem>

It wasn't possible to add it to `aliases.nix` because `lispPackages.nyxt` isn't a top-level package, so I made `lispPackages.nyxt` to throw an error message instead.
