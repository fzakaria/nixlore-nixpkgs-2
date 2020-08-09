From: "mdlayher" <mdlayher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] corerad: 0.2.7 -> 0.2.8
Date: Sun, 09 Aug 2020 17:24:49 +0000
Message-ID: <94953.rc467608095@nixpkgs.nixlore.dev>
In-Reply-To: <94953.rc467502323@nixpkgs.nixlore.dev>
References: <94953@nixpkgs.nixlore.dev> <94953.rc467502323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94953#discussion_r467608095
X-GitHub-Login: mdlayher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/corerad.nix b/nixos/modules/services/networking/corerad.nix
> @@ -81,6 +81,7 @@ in {
>          NotifyAccess = "main";
>          ExecStart = "${getBin cfg.package}/bin/corerad -c=${cfg.configFile}";
>          Restart = "on-failure";
> +        RestartKillSignal = "SIGHUP";

Not a problem, done!
