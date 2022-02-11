From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] furnace: init at 0.5.6
Date: Fri, 11 Feb 2022 11:42:36 +0000
Message-ID: <158229.rc804574921@nixpkgs.nixlore.dev>
In-Reply-To: <158229.rc804500839@nixpkgs.nixlore.dev>
References: <158229@nixpkgs.nixlore.dev> <158229.rc804500839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158229#discussion_r804574921
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/furnace/default.nix b/pkgs/applications/audio/furnace/default.nix
> @@ -0,0 +1,96 @@
> [...]
> +
> +  passthru.updateScript = nix-update-script {
> +    attrPath = pname;
> +  };
> +
> +  meta = with lib; {
> +    description = "Multi-system chiptune tracker compatible with DefleMask modules";
> +    inherit (src.meta) homepage;

Gotta question the purpose of the attribute then if we don't want to encourage its use, but fine.
