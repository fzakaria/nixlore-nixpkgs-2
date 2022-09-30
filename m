From: "NukaDuka" <NukaDuka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] karma: init at 0.108
Date: Fri, 30 Sep 2022 12:25:14 +0000
Message-ID: <191922.rc984535802@nixpkgs.nixlore.dev>
In-Reply-To: <191922.rc984502613@nixpkgs.nixlore.dev>
References: <191922@nixpkgs.nixlore.dev> <191922.rc984502613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191922#discussion_r984535802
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

Isn't it usually the default for servers to listen on all interfaces instead of 127.0.0.1?
