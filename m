From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] discourse: 2.7.9 -> 2.8.0.beta9
Date: Tue, 30 Nov 2021 19:30:08 +0000
Message-ID: <147506.rc759595874@nixpkgs.nixlore.dev>
In-Reply-To: <147506.patch.125bb7dac1fc@nixpkgs.nixlore.dev>
References: <147506@nixpkgs.nixlore.dev> <147506.patch.125bb7dac1fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147506#discussion_r759595874
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/discourse.nix b/nixos/modules/services/web-apps/discourse.nix
> @@ -824,8 +827,14 @@ in
>        upstreams.discourse.servers."unix:/run/discourse/sockets/unicorn.sock" = {};
>  
>        appendHttpConfig = ''
> +        # Additional MIME types that nginx should handle

Our nginx uses mailcap mime.types which already includes those.
