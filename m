From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] factorio: Add loadLatestSave
Date: Tue, 03 May 2022 19:41:38 +0000
Message-ID: <170912.rc864134836@nixpkgs.nixlore.dev>
In-Reply-To: <170912.rc863182489@nixpkgs.nixlore.dev>
References: <170912@nixpkgs.nixlore.dev> <170912.rc863182489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170912#discussion_r864134836
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/factorio.nix b/nixos/modules/services/games/factorio.nix
> @@ -87,6 +87,18 @@ in
> [...]
> +        default = true;
> +        description = ''
> +          Load the latest savegame on startup. This overrides saveName, in that the latest
> +          save will always be used even if a saved game of the given name exists. It still
> +          controls the 'canonical' name of the savegame.
> +
> +          Set this to true to have the server automatically reload a recent autosave after
> +          a crash.

"crash or desync". We already have this behavior for a clean restart.
