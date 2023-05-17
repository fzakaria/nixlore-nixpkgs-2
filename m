From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncthing: applied rfc42 and added some additional options
Date: Wed, 17 May 2023 14:07:06 +0000
Message-ID: <226088.rc1196581497@nixpkgs.nixlore.dev>
In-Reply-To: <226088.patch.32866f8d5897@nixpkgs.nixlore.dev>
References: <226088@nixpkgs.nixlore.dev> <226088.patch.32866f8d5897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226088#discussion_r1196581497
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/syncthing.nix b/nixos/modules/services/networking/syncthing.nix
> @@ -7,25 +7,20 @@ let
>    opt = options.services.syncthing;
>    defaultUser = "syncthing";
>    defaultGroup = defaultUser;
> +  settingsFormat = pkgs.formats.json { };

@Xyz00777 can you elaborate what is this doing exactly? Could it be related to @azahi's issue?
