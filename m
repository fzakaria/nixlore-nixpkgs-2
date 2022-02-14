From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] murmur: Deprecate old name
Date: Mon, 14 Feb 2022 20:52:45 +0000
Message-ID: <140147.rc806229799@nixpkgs.nixlore.dev>
In-Reply-To: <140147.rc786176632@nixpkgs.nixlore.dev>
References: <140147@nixpkgs.nixlore.dev> <140147.rc786176632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140147#discussion_r806229799
X-GitHub-Login: infinisil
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

See also NixOS/rfcs#52. Additionally I think just changing the name here would break things, because `/var/lib/nixos/{u,g}id-map` still maps `murmur` to 117. Not sure about the consequences.
