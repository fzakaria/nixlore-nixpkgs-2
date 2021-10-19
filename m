From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] qt6: init at 6.2.0
Date: Tue, 19 Oct 2021 07:51:15 +0000
Message-ID: <141883.rc731587843@nixpkgs.nixlore.dev>
In-Reply-To: <141883.patch.5b94a60ae7d8@nixpkgs.nixlore.dev>
References: <141883@nixpkgs.nixlore.dev> <141883.patch.5b94a60ae7d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141883#discussion_r731587843
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/qt6-packages.nix b/pkgs/top-level/qt6-packages.nix
> @@ -0,0 +1,23 @@
> [...]
> +  libsForQt6 = self;
> +  callPackage = self.callPackage;
> +
> +in (qt6 // {
> +
> +  inherit qt6;
> +
> +})))

Missing final new line.
