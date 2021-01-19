From: "ymarkus" <ymarkus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bookstack: init at 0.31.7, nixos/bookstack: init
Date: Tue, 19 Jan 2021 08:38:08 +0000
Message-ID: <109711.rc559998241@nixpkgs.nixlore.dev>
In-Reply-To: <109711.rc559903826@nixpkgs.nixlore.dev>
References: <109711@nixpkgs.nixlore.dev> <109711.rc559903826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109711#discussion_r559998241
X-GitHub-Login: ymarkus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/bookstack.nix b/nixos/modules/services/web-apps/bookstack.nix
> @@ -0,0 +1,319 @@
> [...]
> +      default = pkgs.bookstack.override {
> +        dataDir = cfg.dataDir;
> +      };
> +      defaultText = "pkgs.bookstack";
> +      description = "BookStack package to use.";
> +    };
> +
> +    appKey = mkOption {

I'm sorry, I'm not quite sure what you're saying. I've basically copied this way of working from some other packages (I think DokuWiki was one of them).
