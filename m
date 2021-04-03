From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jmusicbot: init at 0.3.3, nixos/jmusicbot: init
Date: Sat, 03 Apr 2021 00:34:32 +0000
Message-ID: <117847.rc606535178@nixpkgs.nixlore.dev>
In-Reply-To: <117847.rc606500230@nixpkgs.nixlore.dev>
References: <117847@nixpkgs.nixlore.dev> <117847.rc606500230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117847#discussion_r606535178
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/jmusicbot.nix b/nixos/modules/services/audio/jmusicbot.nix
> @@ -0,0 +1,39 @@
> [...]
> +      description = "Discord music bot that's easy to set up and run yourself!";
> +      serviceConfig = {
> +        ExecStart = "${pkgs.jmusicbot}/bin/JMusicBot";
> +        WorkingDirectory = cfg.stateDir;
> +        Restart = "always";
> +        RestartSec = 20;
> +        DynamicUser = true;
> +        StateDirectory = [ name "${cfg.stateDir}" ];

Thanks. I think I should have it right now.
