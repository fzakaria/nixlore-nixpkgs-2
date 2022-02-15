From: "hexagonal-sun" <hexagonal-sun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] volk: fix build for apple silicon
Date: Tue, 15 Feb 2022 20:33:13 +0000
Message-ID: <160152.rc807291056@nixpkgs.nixlore.dev>
In-Reply-To: <160152.rc807157362@nixpkgs.nixlore.dev>
References: <160152@nixpkgs.nixlore.dev> <160152.rc807157362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160152#discussion_r807291056
X-GitHub-Login: hexagonal-sun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/volk/cpu-features-apple-silicon.patch b/pkgs/development/libraries/volk/cpu-features-apple-silicon.patch
> @@ -0,0 +1,276 @@
> +--- a/cpu_features/CMakeLists.txt.orig

I got this patch from the macports repo (see [here](https://github.com/macports/macports-ports/blob/master/science/volk/files/patch-cpu_features-add-support-for-ARM64.diff)).  I could fetch it from there? However, the patch did need some modification, I think the patch was applied at a different level of the tree and I had to prepend 'a/' and 'b/' to the file paths.
