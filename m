From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] preload: init at 0.6.4
Date: Tue, 15 Mar 2022 19:07:55 +0000
Message-ID: <141583.rc827324336@nixpkgs.nixlore.dev>
In-Reply-To: <141583.patch.ed2b4b3cd715@nixpkgs.nixlore.dev>
References: <141583@nixpkgs.nixlore.dev> <141583.patch.ed2b4b3cd715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141583#discussion_r827324336
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/preload.nix b/nixos/modules/programs/preload.nix
> @@ -0,0 +1,172 @@
> [...]
> +            memcached = 0;
> +          };
> +          system = {
> +            doscan = "true";
> +            dopredict = "true";
> +            autosave = 3600;
> +            mapprefix = "/run/current-system/sw/share;/run/current-system/sw/lib;!/";
> +            exeprefix = "!/run/current-system/sw/sbin/;/run/current-system/sw/bin;!/";

@GustavoPeredo are you sure it works fine? the things that i am most concerned about are these 2
