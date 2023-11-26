From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mastodon: use unix socket for redis
Date: Sun, 26 Nov 2023 13:58:56 +0000
Message-ID: <117501.rc1405405415@nixpkgs.nixlore.dev>
In-Reply-To: <117501.rc1404841666@nixpkgs.nixlore.dev>
References: <117501@nixpkgs.nixlore.dev> <117501.rc1404841666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117501#discussion_r1405405415
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
> @@ -394,14 +393,36 @@ in {
> [...]
> +
> +        enableUnixSocket = lib.mkOption {
> +          description = lib.mdDoc "Use Unix socket";
> +          type = lib.types.bool;
> +          default = true;
> +        };
> +
> +        nameSpace = lib.mkOption {

Ok, removed this option.
