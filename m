From: "ardumont" <ardumont@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] mediatomb: Improve service + add gerbera support and tests
Date: Fri, 24 Jul 2020 05:56:35 +0000
Message-ID: <93450.rc459864725@nixpkgs.nixlore.dev>
In-Reply-To: <93450.rc459118540@nixpkgs.nixlore.dev>
References: <93450@nixpkgs.nixlore.dev> <93450.rc459118540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93450#discussion_r459864725
X-GitHub-Login: ardumont
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/mediatomb.nix b/nixos/modules/services/misc/mediatomb.nix
> @@ -206,83 +257,129 @@ in {
> [...]
>          description = ''
>            A specific interface to bind to.
>          '';
>        };
>  
> +      openFirewall = mkOption {
> +        type = types.bool;
> +        default = true;  # On by default for retro-compatibility with existing behavior

So, the option is false by default now. And I added a note in the release-note (20.09) in the breaking-compatibility section about it.
