From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rimgo: init at 1.2.0 & module
Date: Tue, 12 Sep 2023 15:28:46 +0000
Message-ID: <253548.rc1323220424@nixpkgs.nixlore.dev>
In-Reply-To: <253548.rc1320931764@nixpkgs.nixlore.dev>
References: <253548@nixpkgs.nixlore.dev> <253548.rc1320931764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253548#discussion_r1323220424
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/rimgo.nix b/nixos/modules/services/web-apps/rimgo.nix
> @@ -0,0 +1,94 @@
> [...]
> +      example = 69420;
> +      description = "The port to use.";
> +    };
> +    address = mkOption {
> +      type = types.str;
> +      default = "127.0.0.1";
> +      description = "The address to listen on.";
> +    };

I removed the `address` option and just set `"127.0.0.1"` as the default address, but as i have pointed out in the other suggestion above, port is more complex and afaik, usually a separate option, so i left that in there for now.
