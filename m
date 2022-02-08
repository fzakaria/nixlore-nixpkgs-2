From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [21.11] Placeholder for `meta.buildDocsInSandbox`
Date: Tue, 08 Feb 2022 16:23:35 +0000
Message-ID: <158642.rc801819513@nixpkgs.nixlore.dev>
In-Reply-To: <158642.patch.364d7403b861@nixpkgs.nixlore.dev>
References: <158642@nixpkgs.nixlore.dev> <158642.patch.364d7403b861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158642#discussion_r801819513
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/meta.nix b/nixos/modules/misc/meta.nix
> @@ -54,6 +54,18 @@ in
> [...]
>        };
>  
> +      buildDocsInSandbox = mkOption {
> +        type = types.bool // {
> +          merge = loc: defs: defs;
> +        };
> +        internal = true;
> +        default = true;

```suggestion
        default = false;
```
