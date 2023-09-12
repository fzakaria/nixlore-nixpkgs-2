From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/synapse: add support for workers, cleanup
Date: Tue, 12 Sep 2023 15:11:34 +0000
Message-ID: <241973.rc1323195474@nixpkgs.nixlore.dev>
In-Reply-To: <241973.rc1323119096@nixpkgs.nixlore.dev>
References: <241973@nixpkgs.nixlore.dev> <241973.rc1323119096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241973#discussion_r1323195474
X-GitHub-Login: 999eagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/synapse.nix b/nixos/modules/services/matrix/synapse.nix
> @@ -154,7 +197,108 @@ in {
> [...]
> +                  "federation"
> +                  "keys"
> +                  "media"
> +                  "metrics"
> +                  "openid"
> +                  "replication"
> +                  "static"
> +                  "health"

Fixed
