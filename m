From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nextcloud: restrict web server support to nginx; stop sharing nginx user/group; improve setup service
Date: Thu, 30 Jul 2020 05:07:05 +0000
Message-ID: <93584.rc462738115@nixpkgs.nixlore.dev>
In-Reply-To: <93584.patch.128dbb31cca3@nixpkgs.nixlore.dev>
References: <93584@nixpkgs.nixlore.dev> <93584.patch.128dbb31cca3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93584#discussion_r462738115
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -91,16 +91,6 @@ in {
>        '';
>      };
>  
> -    nginx.enable = mkOption {

The only argument against removing this option is if your `nginx` is running somewhere else i.e. in a different host/container.
