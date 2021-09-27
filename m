From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/vaultwarden: make state directory configurable
Date: Mon, 27 Sep 2021 19:48:43 +0000
Message-ID: <139645.rc716994628@nixpkgs.nixlore.dev>
In-Reply-To: <139645.patch.12ac8877bd7d@nixpkgs.nixlore.dev>
References: <139645@nixpkgs.nixlore.dev> <139645.patch.12ac8877bd7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139645#discussion_r716994628
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/vaultwarden/default.nix b/nixos/modules/services/security/vaultwarden/default.nix
> @@ -145,7 +153,8 @@ in {
>          ProtectHome = "true";
>          ProtectSystem = "strict";
>          AmbientCapabilities = "CAP_NET_BIND_SERVICE";
> -        StateDirectory = "bitwarden_rs";

See above comments.
