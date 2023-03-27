From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Systemd stage 1 networkd
Date: Mon, 27 Mar 2023 23:12:10 +0000
Message-ID: <169116.rc1149872155@nixpkgs.nixlore.dev>
In-Reply-To: <169116@nixpkgs.nixlore.dev>
References: <169116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169116#discussion_r1149872155
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/systemd-types.nix b/nixos/lib/systemd-types.nix
> @@ -40,7 +40,7 @@ rec {
>        enable = mkEnableOption (lib.mdDoc "copying of this file and symlinking it") // { default = true; };
>  
>        target = mkOption {
> -        type = types.path;
> +        type = types.str;

If I remember correctly `types.path` also accepts strings that represent paths. So this generalizes what is already accepted.
