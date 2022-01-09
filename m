From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: add functions and documentation for escaping systemd Exec* directives
Date: Sun, 09 Jan 2022 10:14:06 +0000
Message-ID: <154113.rc780760801@nixpkgs.nixlore.dev>
In-Reply-To: <154113.rc780756400@nixpkgs.nixlore.dev>
References: <154113@nixpkgs.nixlore.dev> <154113.rc780756400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154113#discussion_r780760801
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/writing-modules.chapter.md b/nixos/doc/manual/development/writing-modules.chapter.md
> @@ -153,6 +164,48 @@ in {
> [...]
> +::: {#exec-escaping-example .example}
> +::: {.title}
> +**Example: Escaping in Exec directives**
> +:::
> +```nix
> +{ config, lib, pkgs, utils, ... }:
> +
> +with lib;

we took that from the example right above this one. if we change it, should we change that one too?
