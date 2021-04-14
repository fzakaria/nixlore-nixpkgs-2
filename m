From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/programs/fish: add shellAbbrs config
Date: Wed, 14 Apr 2021 19:48:43 +0000
Message-ID: <118828.rc613541902@nixpkgs.nixlore.dev>
In-Reply-To: <118828.patch.54668c575c59@nixpkgs.nixlore.dev>
References: <118828@nixpkgs.nixlore.dev> <118828.patch.54668c575c59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118828#discussion_r613541902
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/fish.nix b/nixos/modules/programs/fish.nix
> @@ -83,6 +83,18 @@ in
>          '';
>        };
>  
> +      abbreviations = mkOption {

To align with the current variable naming scheme:

```suggestion
      shellAbbrs = mkOption {
```
