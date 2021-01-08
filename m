From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pomerium: init at 0.13.3
Date: Fri, 08 Jan 2021 23:34:23 +0000
Message-ID: <108745.rc554247093@nixpkgs.nixlore.dev>
In-Reply-To: <108745.rc553921617@nixpkgs.nixlore.dev>
References: <108745@nixpkgs.nixlore.dev> <108745.rc553921617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108745#discussion_r554247093
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/pomerium.nix b/nixos/modules/services/web-servers/pomerium.nix
> @@ -0,0 +1,665 @@
> [...]
> +        the challenge response.
> +
> +        If you're using an HTTP-based challenge, you probably want to use the
> +        Pomerium-native autocert option instead.
> +      '';
> +    };
> +
> +    config = mkOption {

RFC42 is in its final stages so that should be any day now :+1:
