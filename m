From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/modules: Document `_module.args`
Date: Thu, 24 Mar 2022 13:34:28 +0000
Message-ID: <165540.rc834312834@nixpkgs.nixlore.dev>
In-Reply-To: <165540.rc834147893@nixpkgs.nixlore.dev>
References: <165540@nixpkgs.nixlore.dev> <165540.rc834147893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165540#discussion_r834312834
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -153,8 +154,74 @@ rec {
> [...]
> +            '';
> +            # TODO: Change the type of this option to a submodule with a
> +            # freeformType, so that individual arguments can be documented
> +            # separately
> +            description = ''
> +              Additional arguments passed to each module in addition to ones
> +              like <literal>lib</literal>, <literal>config</literal>,
> +              <literal>pkgs</literal>, <literal>modulesPath</literal> for

I just dropped the `for nixpkgs`. This sentence specifically says "ones like ...", which indicates that it's just an example of some arguments the reader might be familiar with. I think this should be fine
