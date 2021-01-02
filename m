From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ambiclimate: init at 0.2.1
Date: Sat, 02 Jan 2021 16:38:58 +0000
Message-ID: <108233.rc550898212@nixpkgs.nixlore.dev>
In-Reply-To: <108233.patch.ebf4ede91478@nixpkgs.nixlore.dev>
References: <108233@nixpkgs.nixlore.dev> <108233.patch.ebf4ede91478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108233#discussion_r550898212
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
> @@ -25,7 +25,7 @@
>      "almond" = ps: with ps; [ aiohttp-cors ]; # missing inputs: pyalmond
>      "alpha_vantage" = ps: with ps; [ ]; # missing inputs: alpha_vantage
>      "amazon_polly" = ps: with ps; [ boto3 ];
> -    "ambiclimate" = ps: with ps; [ aiohttp-cors ]; # missing inputs: ambiclimate
> +    "ambiclimate" = ps: with ps; [ aiohttp-cors ambiclimate ];

<s>Please move this into a separate commit as you are modifying the home-assistant package.</s>

I'm a bit torn here, since reverting it separately is probably not too helpful, it's just how I've had it seen done in the past and it made sense to me to separate it like that.
