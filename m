From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] yabridge,yabridgectl: init at 3.0.0
Date: Sat, 09 Jan 2021 23:51:09 +0000
Message-ID: <108835.rc554487482@nixpkgs.nixlore.dev>
In-Reply-To: <108835.rc554444362@nixpkgs.nixlore.dev>
References: <108835@nixpkgs.nixlore.dev> <108835.rc554444362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108835#discussion_r554487482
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

Yeah :confused:, but without the patch `yabridgectl` won't be able to find `libyabridge.so`. I'm okay with maintaining this patch, I have a pretty good workflow setup for it.

I'll try to see if I can refactor it into something that can be upstreamed, but it would be more complicated than this patch, so it would probably be better to keep this for now.
