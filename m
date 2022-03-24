From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/modules: Document `_module.args`
Date: Thu, 24 Mar 2022 10:36:07 +0000
Message-ID: <165540.rc834158267@nixpkgs.nixlore.dev>
In-Reply-To: <165540.patch.25de2935efce@nixpkgs.nixlore.dev>
References: <165540@nixpkgs.nixlore.dev> <165540.patch.25de2935efce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165540#discussion_r834158267
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -153,8 +154,74 @@ rec {
> [...]
> +            description = ''
> +              Additional arguments passed to each module in addition to ones
> +              like <literal>lib</literal>, <literal>config</literal>,
> +              <literal>pkgs</literal>, <literal>modulesPath</literal> for
> +              nixpkgs. This option is also available to all submodules. These
> +              arguments are not evaluated by the module system.
> +
> +              A number of arguments are already passed by default, of which the

```suggestion
              Some arguments are already passed by default, of which the
```
