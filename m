From: "CorbanR" <CorbanR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libpulsar: init at 2.9.1
Date: Mon, 17 Jan 2022 18:46:28 +0000
Message-ID: <149751.rc786236963@nixpkgs.nixlore.dev>
In-Reply-To: <149751.rc780689964@nixpkgs.nixlore.dev>
References: <149751@nixpkgs.nixlore.dev> <149751.rc780689964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149751#discussion_r786236963
X-GitHub-Login: CorbanR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libpulsar/default.nix b/pkgs/development/libraries/libpulsar/default.nix
> @@ -0,0 +1,98 @@
> [...]
> +
> +let
> +  /*
> +    Check if null or false
> +    Example:
> +    let result = enableFeature null
> +    => "OFF"
> +    let resule = enableFeature false

Thank you for the review! Fixed!. Me and a few people I work with use this lib in order for https://github.com/instructure/pulsar-client-ruby to work.
