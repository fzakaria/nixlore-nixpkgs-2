From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildMix: fix: initial try
Date: Mon, 08 Mar 2021 06:04:13 +0000
Message-ID: <112477.rc589187869@nixpkgs.nixlore.dev>
In-Reply-To: <112477.rc576360720@nixpkgs.nixlore.dev>
References: <112477@nixpkgs.nixlore.dev> <112477.rc576360720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112477#discussion_r589187869
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/beam.section.md b/doc/languages-frameworks/beam.section.md
> @@ -56,11 +56,65 @@ Mix functions similarly to Rebar3, except we use `buildMix` instead of `buildReb
> [...]
>  Alternatively, we can use `buildHex` as a shortcut:
> 
> +#### buildMix - Elixir Phoenix example
> +
> +Here is how your default.nix file would look like
> +
> +```default.nix
> +with import <nixpkgs-unstable> { };

How would you remember to fix it? Also if you read the unstable manual than we can assume that nixpkgs is unstable. Also choosing `nixpkgs-unstable` as an channel name is completely arbitrary.
