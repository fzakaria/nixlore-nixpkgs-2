From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] yabridge,yabridgectl: init at 3.0.0
Date: Sat, 09 Jan 2021 18:18:35 +0000
Message-ID: <108835.rc554456448@nixpkgs.nixlore.dev>
In-Reply-To: <108835.rc554444362@nixpkgs.nixlore.dev>
References: <108835@nixpkgs.nixlore.dev> <108835.rc554444362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108835#discussion_r554456448
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/yabridgectl/libyabridge-from-nix-profiles.patch b/pkgs/tools/audio/yabridgectl/libyabridge-from-nix-profiles.patch
> @@ -0,0 +1,68 @@
> +diff --git a/tools/yabridgectl/src/config.rs b/tools/yabridgectl/src/config.rs
> +index fbb6b97..1f48797 100644
> +--- a/tools/yabridgectl/src/config.rs
> ++++ b/tools/yabridgectl/src/config.rs

No, I wrote this myself. It's a patch specific to Nix, so I don't think something like this would be accepted upstream. Do you know if there's a better way to approach this that could be upstreamed? I got the idea from [pkgs/development/libraries/aspell/data-dirs-from-nix-profiles.patch](https://github.com/NixOS/nixpkgs/blob/3e5714a7e272439fff680c983415a2beb66639b5/pkgs/development/libraries/aspell/data-dirs-from-nix-profiles.patch).
