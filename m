From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Split nixos/nix-daemon.nix
Date: Thu, 06 Jul 2023 22:21:56 +0000
Message-ID: <241690.rc1254981284@nixpkgs.nixlore.dev>
In-Reply-To: <241690.patch.5c0c96a8283d@nixpkgs.nixlore.dev>
References: <241690@nixpkgs.nixlore.dev> <241690.patch.5c0c96a8283d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241690#discussion_r1254981284
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/version.nix b/nixos/modules/misc/version.nix
> @@ -140,13 +140,6 @@ in
> [...]
>      };
>  
> -    defaultChannel = mkOption {
> -      internal = true;
> -      type = types.str;
> -      default = "https://nixos.org/channels/nixos-unstable";
> -      description = lib.mdDoc "Default NixOS channel to which the root user is subscribed.";
> -    };

Oh gawd, that was here?!
