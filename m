From: "NukaDuka" <NukaDuka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] karma: init at 0.108
Date: Sat, 01 Oct 2022 19:22:31 +0000
Message-ID: <191922.rc985135511@nixpkgs.nixlore.dev>
In-Reply-To: <191922.rc984502613@nixpkgs.nixlore.dev>
References: <191922@nixpkgs.nixlore.dev> <191922.rc984502613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191922#discussion_r985135511
X-GitHub-Login: NukaDuka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/karma.nix b/nixos/modules/services/monitoring/karma.nix
> @@ -0,0 +1,179 @@
> [...]
> +      example = [
> +        "--alertmanager.timeout 10s"
> +      ];
> +    };
> +
> +    address = mkOption {
> +      type = types.str;
> +      default = "0.0.0.0";

The upstream author does recommend using this behind a reverse proxy like nginx, makes sense. I'll change it.
