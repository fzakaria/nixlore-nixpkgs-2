From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs-manual-mmdoc, nixos-manual-mmdoc: init
Date: Fri, 20 Oct 2023 19:17:25 +0000
Message-ID: <108063.rc1367409910@nixpkgs.nixlore.dev>
In-Reply-To: <108063.patch.2a912c1289eb@nixpkgs.nixlore.dev>
References: <108063@nixpkgs.nixlore.dev> <108063.patch.2a912c1289eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108063#discussion_r1367409910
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
> +  '';
> +in
> +writeScriptBin "nixpkgs-manual-mmdoc-watch" ''
> +  killbg() {

Some formatting of the shell code would be nice
