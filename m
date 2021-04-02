From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jmusicbot: init at 0.3.3, nixos/jmusicbot: init
Date: Fri, 02 Apr 2021 19:51:37 +0000
Message-ID: <117847.rc606393549@nixpkgs.nixlore.dev>
In-Reply-To: <117847.rc602878690@nixpkgs.nixlore.dev>
References: <117847@nixpkgs.nixlore.dev> <117847.rc602878690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117847#discussion_r606393549
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/jmusicbot.nix b/nixos/modules/services/audio/jmusicbot.nix
> @@ -0,0 +1,42 @@
> [...]
> +  options = {
> +    services.jmusicbot = {
> +      enable = mkEnableOption "jmusicbot, a Discord music bot that's easy to set up and run yourself!";
> +
> +      serversettings = mkOption {
> +        type = types.path;
> +        description = ''
> +          Location where config.txt and serversettings.json is saved.

No because I am being lazy and it contains a token which can't easily be removed. Also I could not get it to drop the serversettings.json which is modified at runtime to a different directory than the config.txt even though it has an option for this.
