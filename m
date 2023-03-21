From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] docs/stdenv: Document updateScript features
Date: Tue, 21 Mar 2023 10:31:23 +0000
Message-ID: <200951.rc1143173327@nixpkgs.nixlore.dev>
In-Reply-To: <200951.patch.90074803e6bb@nixpkgs.nixlore.dev>
References: <200951@nixpkgs.nixlore.dev> <200951.patch.90074803e6bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200951#discussion_r1143173327
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
> @@ -283,39 +283,107 @@ Values inside it are not passed to the builder, so you can change them without t
> [...]
> +    attrPath = pname;
> +    supportedFeatures = [ … ];
> +  };
> +  ```
> +
> +##### How update scripts are executed? {#var-passthru-updateScript-execution}
> +
> +Update scripts are to be invoked by `maintainers/scripts/update.nix` script. You can run `nix-shell maintainers/scripts/update.nix` in the root of Nixpkgs repository for information on how to use it. `update.nix` offers several modes for selecting packages to update (e.g. select by attribute path, traverse Nixpkgs and filter by maintainer…), and it will execute update scripts for all matched packages that have an `updateScript` attribute.

```suggestion
Update scripts are to be invoked by `maintainers/scripts/update.nix` script.
You can run `nix-shell maintainers/scripts/update.nix` in the root of Nixpkgs repository for information on how to use it.
`update.nix` offers several modes for selecting packages to update (e.g. select by attribute path, traverse Nixpkgs and filter by maintainer, etc.), and it will execute update scripts for all matched packages that have an `updateScript` attribute.
```
