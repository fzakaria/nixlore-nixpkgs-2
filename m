From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ventoy: 1.0.90 -> 1.0.91
Date: Tue, 18 Apr 2023 14:12:09 +0000
Message-ID: <225826.rc1170104096@nixpkgs.nixlore.dev>
In-Reply-To: <225826.patch.41b8859a24c3@nixpkgs.nixlore.dev>
References: <225826@nixpkgs.nixlore.dev> <225826.patch.41b8859a24c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225826#discussion_r1170104096
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1666,6 +1666,8 @@ mapAliases ({
>    vaultwarden-vault = vaultwarden.webvault; # Added 2022-12-13
>    varnish71 = throw "varnish71 was removed from nixpkgs, because it was superseded upstream. Please switch to a different release"; # Added 2022-11-08
>    vdirsyncerStable  = vdirsyncer; # Added 2020-11-08, see https://github.com/NixOS/nixpkgs/issues/103026#issuecomment-723428168
> +  ventoy-bin = throw "ventoy-bin has been renamed to ventoy"; # Added 2023-04-12
> +  ventoy-bin-full = throw "ventoy-bin-full has been renamed to ventoy-full"; # Added 2023-04-12

This should not be a throw if it can be a simple alias.
