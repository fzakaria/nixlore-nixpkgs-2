From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/archisteamfarm: init; ASF-ui: init; ArchiSteamFarm: 5.1.5.3 -> 5.2.0.10 & fix build on aarch-64
Date: Tue, 07 Dec 2021 18:57:08 +0000
Message-ID: <148541.rc764279564@nixpkgs.nixlore.dev>
In-Reply-To: <148541.rc762494244@nixpkgs.nixlore.dev>
References: <148541@nixpkgs.nixlore.dev> <148541.rc762494244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148541#discussion_r764279564
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/ArchiSteamFarm/web-ui/default.nix b/pkgs/applications/misc/ArchiSteamFarm/web-ui/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "JustArchiNET";
> +    repo = "ASF-ui";
> +    # updated by the update script
> +    # this is always the commit that should be used with asf-ui from the latest asf version
> +    rev = "cff26d6ebc65c66497a5d68543c695e442f20240";
> +    sha256 = "0nra7xj0lq6dw1312fa956ivsg9df08pbxmdmws9ilvq2nzf55v1";
> +  };

I don't think we safe anything here. Having two sources which are in sum as big as the combined src does not keep the size down.
