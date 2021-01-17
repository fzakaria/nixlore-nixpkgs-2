From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] etebase-server: init at 0.7.0
Date: Sun, 17 Jan 2021 15:28:14 +0000
Message-ID: <104003.rc559196932@nixpkgs.nixlore.dev>
In-Reply-To: <104003.rc559194896@nixpkgs.nixlore.dev>
References: <104003@nixpkgs.nixlore.dev> <104003.rc559194896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104003#discussion_r559196932
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
> @@ -347,6 +347,7 @@ in
>        #mailman = 316;  # removed 2019-08-30
>        zigbee2mqtt = 317;
>        # shadow = 318; # unused
> +      etebase-server = 319;

I'm not really sure how this might affect the server, but I removed the static IDs, and it still seems to work.
