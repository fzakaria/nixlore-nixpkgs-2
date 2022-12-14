From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] akkoma: init at 3.5.0
Date: Wed, 14 Dec 2022 15:49:25 +0000
Message-ID: <192285.rc1048643622@nixpkgs.nixlore.dev>
In-Reply-To: <192285.rc1045149613@nixpkgs.nixlore.dev>
References: <192285@nixpkgs.nixlore.dev> <192285.rc1045149613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192285#discussion_r1048643622
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/akkoma.nix b/nixos/modules/services/web-apps/akkoma.nix
> @@ -0,0 +1,1031 @@
> [...]
> +        Type = "exec";
> +        User = cfg.user;
> +        Group = cfg.group;
> +        UMask = "0077";
> +
> +        RuntimeDirectory = "akkoma";
> +        RuntimeDirectoryMode = "0711";
> +        RuntimeDirectoryPreserve = true;

Will do.
