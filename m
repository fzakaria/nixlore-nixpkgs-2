From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modemmanager: 1.18.2 -> 1.18.4
Date: Mon, 17 Jan 2022 22:37:41 +0000
Message-ID: <155414.rc786317950@nixpkgs.nixlore.dev>
In-Reply-To: <155414.patch.8e49e6168afb@nixpkgs.nixlore.dev>
References: <155414@nixpkgs.nixlore.dev> <155414.patch.8e49e6168afb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155414#discussion_r786317950
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/networkmanager.nix b/nixos/modules/services/networking/networkmanager.nix
> @@ -384,6 +384,17 @@ in {
>            so you don't need to to that yourself.
>          '';
>        };
> +
> +      enableFccUnlock = mkOption {

This will also require release notes entry.
