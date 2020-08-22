From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] godot-server, godot-headless: init at 3.2.2
Date: Sat, 22 Aug 2020 15:53:51 +0000
Message-ID: <89511.rc475103605@nixpkgs.nixlore.dev>
In-Reply-To: <89511.patch.92470eba197e@nixpkgs.nixlore.dev>
References: <89511@nixpkgs.nixlore.dev> <89511.patch.92470eba197e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89511#discussion_r475103605
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/godot/headless.nix b/pkgs/development/tools/godot/headless.nix
> @@ -0,0 +1,18 @@
> +{ pkgs, stdenv }:
> +pkgs.godot.overrideAttrs (oldAttrs: rec {

```suggestion
{ godot, stdenv }:
godot.overrideAttrs (oldAttrs: rec {
```
