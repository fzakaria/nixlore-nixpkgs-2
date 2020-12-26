From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netease-music-tui: init at v0.1.2
Date: Sat, 26 Dec 2020 22:59:14 +0000
Message-ID: <107560.rc549040171@nixpkgs.nixlore.dev>
In-Reply-To: <107560.rc548894357@nixpkgs.nixlore.dev>
References: <107560@nixpkgs.nixlore.dev> <107560.rc548894357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107560#discussion_r549040171
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/netease-music-tui/default.nix b/pkgs/applications/audio/netease-music-tui/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "betta-cyber";
> +    repo = "netease-music-tui";
> +    rev = "${version}";
> +    sha256 = "0m5b3q493d32kxznm4apn56216l07b1c49km236i03mpfvdw7m1f";
> +  };
> +
> +  cargoPatches = [ ./cargo-lock.patch ];

The author ignored that file from repo. And take a look like [othter rust package on nixpkgs](https://github.com/NixOS/nixpkgs/blob/2c931312ce6c7baf91ec98e164bef0241fc20aa6/pkgs/applications/misc/effitask/default.nix), I do the same thing. Why must we fetch it from different place.
