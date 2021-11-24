From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add "Lightweight Music Server" application + service
Date: Wed, 24 Nov 2021 13:16:16 +0000
Message-ID: <147206.rc756062326@nixpkgs.nixlore.dev>
In-Reply-To: <147206.patch.b8b238c1f646@nixpkgs.nixlore.dev>
References: <147206@nixpkgs.nixlore.dev> <147206.patch.b8b238c1f646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147206#discussion_r756062326
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/lms.nix b/nixos/modules/services/misc/lms.nix
> @@ -0,0 +1,234 @@
> [...]
> +let
> +  cfg = config.services.lms;
> +in
> +{
> +  options.services.lms = {
> +    enable = mkEnableOption "LMS (Lightweight Music Server). A self-hosted, music streaming server.";
> +
> +    home = mkOption {

We usually call this `stateDir`.
