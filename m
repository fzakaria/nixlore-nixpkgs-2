From: "twitchyliquid64" <twitchyliquid64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wlr-protocols: init at unstable-2021-11-01
Date: Thu, 25 Nov 2021 19:45:23 +0000
Message-ID: <147296.rc757104051@nixpkgs.nixlore.dev>
In-Reply-To: <147296.rc756948309@nixpkgs.nixlore.dev>
References: <147296@nixpkgs.nixlore.dev> <147296.rc756948309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147296#discussion_r757104051
X-GitHub-Login: twitchyliquid64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -20115,6 +20115,8 @@ with pkgs;
>  
>    wiredtiger = callPackage ../development/libraries/wiredtiger { };
>  
> +  wlr-protocols = callPackage ../development/libraries/wlroots/protocols.nix { };

My intent was to stay consistent to the layout for wayland-protocols. I can move it if you prefer?
