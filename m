From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/modules: Document `_module.args`
Date: Tue, 05 Apr 2022 17:46:19 +0000
Message-ID: <165540.rc843104828@nixpkgs.nixlore.dev>
In-Reply-To: <165540.patch.25de2935efce@nixpkgs.nixlore.dev>
References: <165540@nixpkgs.nixlore.dev> <165540.patch.25de2935efce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165540#discussion_r843104828
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -153,8 +154,91 @@ rec {
> [...]
> +               <listitem>
> +                <para>
> +                 <varname>config</varname>: The results of all options after merging the values from all modules together.
> +                </para>
> +               </listitem>
> +               <listitem>
> +                <para>
> +                 <varname>options</varname>: The options declared in all modules.

```suggestion
                 <varname>options</varname>: The options declared in all modules, where "all modules" is defined the same as in <varname>config</varname>.
```
