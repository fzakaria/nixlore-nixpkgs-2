From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] [WIP]: initrd: Use systemd
Date: Mon, 30 Aug 2021 00:00:08 +0000
Message-ID: <120015.rc698091548@nixpkgs.nixlore.dev>
In-Reply-To: <120015.rc694664641@nixpkgs.nixlore.dev>
References: <120015@nixpkgs.nixlore.dev> <120015.rc694664641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120015#discussion_r698091548
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/default.nix b/nixos/default.nix
> @@ -34,6 +34,7 @@ in
>  
>  {
>    inherit (eval) pkgs config options;
> +  inherit vmConfig;

It's not technically required, so yea I can remove it from this PR. I do find it *tremendously* useful to have in nixos/default.nix though, FWIW.
