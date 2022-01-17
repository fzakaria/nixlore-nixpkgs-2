From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] murmur: Deprecate old name
Date: Mon, 17 Jan 2022 17:01:08 +0000
Message-ID: <140147.rc786176632@nixpkgs.nixlore.dev>
In-Reply-To: <140147.patch.8c619d1a1cb2@nixpkgs.nixlore.dev>
References: <140147@nixpkgs.nixlore.dev> <140147.patch.8c619d1a1cb2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140147#discussion_r786176632
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
> @@ -475,7 +475,7 @@ in
>        #minecraft = 114; # unused
>        vault = 115;
>        #ripped = 116; # unused
> -      murmur = 117;
> +      mumble-server = 117;

Why do we need a persistent uid/gid at all? I believ we could be fine with DynamicUser. @hax404?
