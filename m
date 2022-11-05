From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] BeatSaberModManager: init at 0.0.2
Date: Sat, 05 Nov 2022 12:08:12 +0000
Message-ID: <196648.rc1014627328@nixpkgs.nixlore.dev>
In-Reply-To: <196648.rc998709996@nixpkgs.nixlore.dev>
References: <196648@nixpkgs.nixlore.dev> <196648.rc998709996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196648#discussion_r1014627328
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/BeatSaberModManager/default.nix b/pkgs/games/BeatSaberModManager/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +  };
> +
> +  nugetDeps = ./deps.nix;
> +
> +  dotnetInstallFlags = [
> +    # FIXME It doesn't like that for some reason beyond my ability to package dotnet
> +    "-p:PublishSingleFile=false"
> +  ];

Created an issue https://github.com/affederaffe/BeatSaberModManager/issues/5
