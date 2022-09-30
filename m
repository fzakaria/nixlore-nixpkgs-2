From: "NukaDuka" <NukaDuka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] karma: init at 0.108
Date: Fri, 30 Sep 2022 12:09:49 +0000
Message-ID: <191922.rc984523763@nixpkgs.nixlore.dev>
In-Reply-To: <191922.rc984502773@nixpkgs.nixlore.dev>
References: <191922@nixpkgs.nixlore.dev> <191922.rc984502773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191922#discussion_r984523763
X-GitHub-Login: NukaDuka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/karma.nix b/nixos/modules/services/monitoring/karma.nix
> @@ -0,0 +1,179 @@
> [...]
> +
> +    address = mkOption {
> +      type = types.str;
> +      default = "0.0.0.0";
> +      description = mdDoc ''
> +        Hostname or IP to listen on.
> +      '';
> +      example = "127.0.0.1";

They've not specified it here https://github.com/prymitive/karma/blob/main/docs/CONFIGURATION.md#listen

But they are using the golang http.Server so it probably would support that. The upstream default is 0.0.0.0 so should I keep it that way?
