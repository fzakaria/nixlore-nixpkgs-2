From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: stdenv: document meta.mainProgram
Date: Thu, 19 Aug 2021 17:58:03 +0000
Message-ID: <134835.rc692362239@nixpkgs.nixlore.dev>
In-Reply-To: <134835.patch.4b93f966c5c1@nixpkgs.nixlore.dev>
References: <134835@nixpkgs.nixlore.dev> <134835.patch.4b93f966c5c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134835#discussion_r692362239
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/meta.chapter.md b/doc/stdenv/meta.chapter.md
> @@ -114,6 +114,10 @@ For details, see [Licenses](#sec-meta-license).
>  
>  A list of the maintainers of this Nix expression. Maintainers are defined in [`nixpkgs/maintainers/maintainer-list.nix`](https://github.com/NixOS/nixpkgs/blob/master/maintainers/maintainer-list.nix). There is no restriction to becoming a maintainer, just add yourself to that list in a separate commit titled “maintainers: add alice”, and reference maintainers with `maintainers = with lib.maintainers; [ alice bob ]`.
>  
> +### `mainProgram` {#var-meta-mainProgram}
> +
> +The name the main binary for the package. This effects the binary `nix run` executes and falls back to the name of the package. Example: `"rg"`

```suggestion
The name of the main binary for the package. This effects the binary `nix run` executes and falls back to the name of the package. Example: `"rg"`
```
