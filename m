From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/modules: Document `_module.args`
Date: Tue, 05 Apr 2022 18:47:52 +0000
Message-ID: <165540.rc843153949@nixpkgs.nixlore.dev>
In-Reply-To: <165540.rc843103779@nixpkgs.nixlore.dev>
References: <165540@nixpkgs.nixlore.dev> <165540.rc843103779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165540#discussion_r843153949
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -153,8 +154,91 @@ rec {
> [...]
> +               <listitem>
> +                <para>
> +                 <varname>lib</varname>: The nixpkgs library.
> +                </para>
> +               </listitem>
> +               <listitem>
> +                <para>
> +                 <varname>config</varname>: The results of all options after merging the values from all modules together.

I don't think this clarification is needed because it's fairly obvious, submodules have a completely separate option set. This would fit better into the full NixOS documentation, this here should only be a very short explanation, only in relation to `_module.args`.
