From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docs/javascript: advise to create less yarn.nix files
Date: Fri, 29 Jul 2022 16:51:21 +0000
Message-ID: <182702.rc933454526@nixpkgs.nixlore.dev>
In-Reply-To: <182702.patch.d92f25a1f47e@nixpkgs.nixlore.dev>
References: <182702@nixpkgs.nixlore.dev> <182702.patch.d92f25a1f47e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182702#discussion_r933454526
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
> @@ -180,18 +180,25 @@ See `node2nix` [docs](https://github.com/svanderburg/node2nix) for more info.
> [...]
> +  sha256 = "....";
> +};
> +```
>  
>  #### mkYarnPackage {#javascript-yarn2nix-mkYarnPackage}
>  
> -This will by default try to generate a binary. For package only generating static assets (Svelte, Vue, React...), you will need to explicitly override the build step with your instructions. It's important to use the `--offline` flag. For example if you script is `"build": "something"` in package.json use:
> +This will by default try to generate a binary. For package only generating static assets (Svelte, Vue, React, WebPack, ...), you will need to explicitly override the build step with your instructions. It's important to use the `--offline` flag. For example if you script is `"build": "something"` in package.json use:

```suggestion
`mkYarnPackage` will by default try to generate a binary.
For packages that only generate static assets (Svelte, Vue, React, WebPack, ...), you will need to explicitly override the build step with your instructions.

It's important to use the `--offline` flag.
For example, if your script is `"build": "something"` in `package.json` use:
```
