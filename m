From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] discourse: 2.7.9 -> 2.8.0.beta9
Date: Tue, 30 Nov 2021 22:08:07 +0000
Message-ID: <147506.rc759698269@nixpkgs.nixlore.dev>
In-Reply-To: <147506.rc759595874@nixpkgs.nixlore.dev>
References: <147506@nixpkgs.nixlore.dev> <147506.rc759595874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147506#discussion_r759698269
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/discourse.nix b/nixos/modules/services/web-apps/discourse.nix
> @@ -824,8 +827,14 @@ in
>        upstreams.discourse.servers."unix:/run/discourse/sockets/unicorn.sock" = {};
>  
>        appendHttpConfig = ''
> +        # Additional MIME types that nginx should handle

Ah, indeed we do. Removed. :)
