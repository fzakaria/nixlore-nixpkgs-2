From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] consul: rewrite nixos module
Date: Mon, 28 Dec 2020 20:18:38 +0000
Message-ID: <107798.rc549475110@nixpkgs.nixlore.dev>
In-Reply-To: <107798.patch.f84c234a4f32@nixpkgs.nixlore.dev>
References: <107798@nixpkgs.nixlore.dev> <107798.patch.f84c234a4f32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107798#discussion_r549475110
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/consul.nix b/nixos/modules/services/networking/consul.nix
> @@ -40,15 +29,6 @@ in
>          '';
>        };
>  
> -
> -      webUi = mkOption {

I believe `nixos/tests/consul.nix` needs to be adjusted to still evaluate given this change.
