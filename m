From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] tmux.fish: init at e2f67a396c501972a56504fde4065a8c28feba50
Date: Mon, 03 Apr 2023 08:22:04 +0000
Message-ID: <214975.rc1155634183@nixpkgs.nixlore.dev>
In-Reply-To: <214975.r1368527374@nixpkgs.nixlore.dev>
References: <214975@nixpkgs.nixlore.dev> <214975.r1368527374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214975#discussion_r1155634183
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/fish/plugins/default.nix b/pkgs/shells/fish/plugins/default.nix
> @@ -39,4 +39,6 @@ lib.makeScope newScope (self: with self; {
>    sponge = callPackage ./sponge.nix { };
>  
>    tide = callPackage ./tide.nix { };
> +
> +  tmux = callPackage ./tmux.nix { };

```suggestion
  tmux-fish = callPackage ./tmux-fish.nix { };
```
