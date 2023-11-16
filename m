From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs-manual-mmdoc, nixos-manual-mmdoc: init
Date: Thu, 16 Nov 2023 21:50:47 +0000
Message-ID: <108063.rc1396392669@nixpkgs.nixlore.dev>
In-Reply-To: <108063.rc1367409461@nixpkgs.nixlore.dev>
References: <108063@nixpkgs.nixlore.dev> <108063.rc1367409461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108063#discussion_r1396392669
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/nixpkgs-manual-mmdoc-watch/default.nix b/pkgs/tools/nix/nixpkgs-manual-mmdoc-watch/default.nix
> @@ -0,0 +1,19 @@
> +{ writeScriptBin, python3, entr } :
> +let
> +  np-build = writeScriptBin "np-build" ''
> +    nix build .#nixpkgs-manual-mmdoc -L

```suggestion
    nix-build . -A nixpkgs-manual-mmdoc
```
