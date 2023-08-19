From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qscreenshot: 1.0 -> unstable-2021-10-18
Date: Sat, 19 Aug 2023 21:35:35 +0000
Message-ID: <247997.rc1299270745@nixpkgs.nixlore.dev>
In-Reply-To: <247997.patch.3c6eecb8719e@nixpkgs.nixlore.dev>
References: <247997@nixpkgs.nixlore.dev> <247997.patch.3c6eecb8719e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247997#discussion_r1299270745
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -34651,10 +34651,7 @@ with pkgs;
>  
>    qsampler = libsForQt5.callPackage ../applications/audio/qsampler { };
>  
> -  qscreenshot = callPackage ../applications/graphics/qscreenshot {
> -    inherit (darwin.apple_sdk.frameworks) Carbon;

No more Darwin quirks?
