From: "danielphan2003" <danielphan2003@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spotify-spicified: init
Date: Mon, 22 Mar 2021 05:31:33 +0000
Message-ID: <111946.c803773112@nixpkgs.nixlore.dev>
In-Reply-To: <111946@nixpkgs.nixlore.dev>
References: <111946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111946#issuecomment-803773112
X-GitHub-Login: danielphan2003
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried 
```
pkgs.spotify-spicetified.override {
  spotifyLaunchFlags = "--transparent-window-controls";
}
```
causes Nix to wait for spicetify to apply config.

It stucks at: `building spotify-spicified-1.1.46.916.g416cacf1 (installPhase): info Run "spicetify apply" to apply`

cc @pietdevries94 can you try this out?
