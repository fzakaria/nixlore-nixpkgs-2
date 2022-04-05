From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/modules: Document `_module.args`
Date: Tue, 05 Apr 2022 18:01:11 +0000
Message-ID: <165540.rc843116775@nixpkgs.nixlore.dev>
In-Reply-To: <165540.rc843103779@nixpkgs.nixlore.dev>
References: <165540@nixpkgs.nixlore.dev> <165540.rc843103779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165540#discussion_r843116775
X-GitHub-Login: pennae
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

"modules are merged according to the longest common option path prefix"? that covers both configurations (prefix 𝜀) and submodules (nested or not)
