From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docs/javascript: advise to create less yarn.nix files
Date: Fri, 29 Jul 2022 16:48:51 +0000
Message-ID: <182702.rc933452723@nixpkgs.nixlore.dev>
In-Reply-To: <182702.patch.d92f25a1f47e@nixpkgs.nixlore.dev>
References: <182702@nixpkgs.nixlore.dev> <182702.patch.d92f25a1f47e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182702#discussion_r933452723
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
> @@ -201,15 +208,26 @@ The dist phase is also trying to build a binary, the only way to override it is
> [...]
> +  chmod +w node_modules
> +'';
>  ```
>  
>  #### mkYarnModules {#javascript-yarn2nix-mkYarnModules}
>  
> -This will generate a derivation including the node_modules. If you have to build a derivation for an integrated web framework (rails, phoenix..), this is probably the easiest way. [Plausible](https://github.com/NixOS/nixpkgs/blob/master/pkgs/servers/web-apps/plausible/default.nix#L39) offers a good example of how to do this.
> +This will generate a derivation including the node_modules. If you have to build a derivation for an integrated web framework (rails, phoenix..), this is probably the easiest way.

```suggestion
This will generate a derivation including the `node_modules` directory.
If you have to build a derivation for an integrated web framework (rails, phoenix..), this is probably the easiest way.
```
