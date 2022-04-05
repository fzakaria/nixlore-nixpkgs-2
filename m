From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/modules: Document `_module.args`
Date: Tue, 05 Apr 2022 17:54:13 +0000
Message-ID: <165540.rc843111073@nixpkgs.nixlore.dev>
In-Reply-To: <165540.rc843103779@nixpkgs.nixlore.dev>
References: <165540@nixpkgs.nixlore.dev> <165540.rc843103779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165540#discussion_r843111073
X-GitHub-Login: roberth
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


It seems that something is missing from my terminology here. I can't find a word for what's like a level of modules, corresponding to an `evalModules` invocation, whether through `lib` or `types.submodule`. "Modules" is too vague "configuration" is a little more accurate but deemphasizes the `options`. "Configuration fixpoint" will send our readers studying for a day ;). Not sure what to do.
