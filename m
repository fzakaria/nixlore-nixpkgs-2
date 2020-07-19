From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] mediatomb: Improve service + add gerbera support and tests
Date: Sun, 19 Jul 2020 14:55:39 +0000
Message-ID: <93450.rc456918513@nixpkgs.nixlore.dev>
In-Reply-To: <93450.patch.3248506a002a@nixpkgs.nixlore.dev>
References: <93450@nixpkgs.nixlore.dev> <93450.patch.3248506a002a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93450#discussion_r456918513
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/mediatomb.nix b/nixos/modules/services/misc/mediatomb.nix
> @@ -206,20 +253,28 @@ in {
> [...]
> +        default = true;
>          description = ''
> -          The directory where mediatomb stores its state, data, etc.
> +          Whether to list the top-level directory or not (from upnp client standpoint).
>          '';
>        };
>  
>        user = mkOption {

[All options should have types](#76184).
