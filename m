From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] init duckling service
Date: Sat, 17 Apr 2021 11:26:28 +0000
Message-ID: <119672.rc615243612@nixpkgs.nixlore.dev>
In-Reply-To: <119672.patch.e47e2a1b9f89@nixpkgs.nixlore.dev>
References: <119672@nixpkgs.nixlore.dev> <119672.patch.e47e2a1b9f89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119672#discussion_r615243612
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/duckling.nix b/nixos/modules/services/misc/duckling.nix
> @@ -0,0 +1,64 @@
> [...]
> +        type = types.path;
> +        default = "/var/lib/duckling";
> +        description = ''
> +          Directory to store duckling's logs.
> +        '';
> +      };
> +
> +      package = mkOption {

Are there multiple possible packages that can be used here?
