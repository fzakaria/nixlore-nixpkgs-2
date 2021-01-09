From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] yabridge,yabridgectl: init at 3.0.0
Date: Sat, 09 Jan 2021 16:22:49 +0000
Message-ID: <108835.rc554444362@nixpkgs.nixlore.dev>
In-Reply-To: <108835.patch.ebbb927beefe@nixpkgs.nixlore.dev>
References: <108835@nixpkgs.nixlore.dev> <108835.patch.ebbb927beefe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108835#discussion_r554444362
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/yabridgectl/libyabridge-from-nix-profiles.patch b/pkgs/tools/audio/yabridgectl/libyabridge-from-nix-profiles.patch
> @@ -0,0 +1,68 @@
> +diff --git a/tools/yabridgectl/src/config.rs b/tools/yabridgectl/src/config.rs
> +index fbb6b97..1f48797 100644
> +--- a/tools/yabridgectl/src/config.rs
> ++++ b/tools/yabridgectl/src/config.rs

Did you get this from a PR or commit? Please use fetchpatch to get this if so. Otherwise I would prefer upstreaming it if possible.
