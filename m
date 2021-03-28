From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jmusicbot: init at 0.3.3, nixos/jmusicbot: init
Date: Sun, 28 Mar 2021 13:09:45 +0000
Message-ID: <117847.rc602877681@nixpkgs.nixlore.dev>
In-Reply-To: <117847.patch.d8a43688c9de@nixpkgs.nixlore.dev>
References: <117847@nixpkgs.nixlore.dev> <117847.patch.d8a43688c9de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117847#discussion_r602877681
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/jmusicbot.nix b/nixos/modules/services/audio/jmusicbot.nix
> @@ -0,0 +1,42 @@
> [...]
> +  cfg = config.services.jmusicbot;
> +in
> +{
> +  options = {
> +    services.jmusicbot = {
> +      enable = mkEnableOption "jmusicbot, a Discord music bot that's easy to set up and run yourself!";
> +
> +      serversettings = mkOption {

Opinion which should you should feel free to ignore if so inclined: you might want to call this `stateDir` or `configDir` to better match other modules.
