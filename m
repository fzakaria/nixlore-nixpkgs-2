From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs-manual-mmdoc, nixos-manual-mmdoc: init
Date: Fri, 20 Oct 2023 19:16:48 +0000
Message-ID: <108063.rc1367409461@nixpkgs.nixlore.dev>
In-Reply-To: <108063.patch.2a912c1289eb@nixpkgs.nixlore.dev>
References: <108063@nixpkgs.nixlore.dev> <108063.patch.2a912c1289eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108063#discussion_r1367409461
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/nixpkgs-manual-mmdoc-watch/default.nix b/pkgs/tools/nix/nixpkgs-manual-mmdoc-watch/default.nix
> @@ -0,0 +1,19 @@
> +{ writeScriptBin, python3, entr } :
> +let
> +  np-build = writeScriptBin "np-build" ''
> +    nix build .#nixpkgs-manual-mmdoc -L

This impurely depends on experimental-fearure nix-command which should be enabled with the command
