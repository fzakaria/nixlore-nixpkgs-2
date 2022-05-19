From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bird-lg : add package and create service
Date: Thu, 19 May 2022 01:11:31 +0000
Message-ID: <153481.rc876501021@nixpkgs.nixlore.dev>
In-Reply-To: <153481.rc876488497@nixpkgs.nixlore.dev>
References: <153481@nixpkgs.nixlore.dev> <153481.rc876488497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153481#discussion_r876501021
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/bird-lg.nix b/nixos/modules/services/networking/bird-lg.nix
> @@ -0,0 +1,269 @@
> [...]
> +      group = mkOption {
> +        type = types.str;
> +        default = "bird-lg";
> +        description = "Group to run the service.";
> +      };
> +
> +      frontend = {
> +        enable = mkEnableOption "Bird Looking Glass Frontend Webserver";

> can be server publicly

Oh. I didn't notice any SSL options.

> What should I do ?

Entirely optional but it might be nice to mention the intention is to put it behind a reverse proxy.
