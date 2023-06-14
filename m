From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mermaid-filter: init at 1.4.6
Date: Wed, 14 Jun 2023 14:50:06 +0000
Message-ID: <236667.rc1229749037@nixpkgs.nixlore.dev>
In-Reply-To: <236667.patch.0de6d03421dc@nixpkgs.nixlore.dev>
References: <236667@nixpkgs.nixlore.dev> <236667.patch.0de6d03421dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236667#discussion_r1229749037
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/mermaid-filter/default.nix b/pkgs/tools/misc/mermaid-filter/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +, chromium
> +}:
> +
> +let
> +  owner = "raghur";
> +  repo = "mermaid-filter";
> +  version = "1.4.6";
> +in

This approach is not common.
It is better to use `rec`.

LGTM except this.
