From: "billewanick" <billewanick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Lemmy module with database
Date: Tue, 28 Sep 2021 14:13:30 +0000
Message-ID: <139174.rc717622348@nixpkgs.nixlore.dev>
In-Reply-To: <139174.rc715955055@nixpkgs.nixlore.dev>
References: <139174@nixpkgs.nixlore.dev> <139174.rc715955055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139174#discussion_r717622348
X-GitHub-Login: billewanick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/lemmy.nix b/nixos/modules/services/web-apps/lemmy.nix
> @@ -0,0 +1,142 @@
> [...]
> +      default = { };
> +      description = "Lemmy configuration";
> +    };
> +
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    services.lemmy.settings = {

The functional programmer in me is mad I didn't think of doing this.
Super cool!
