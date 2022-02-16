From: "hexagonal-sun" <hexagonal-sun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] volk: fix build for apple silicon
Date: Wed, 16 Feb 2022 11:47:21 +0000
Message-ID: <160152.rc807852112@nixpkgs.nixlore.dev>
In-Reply-To: <160152.rc807157362@nixpkgs.nixlore.dev>
References: <160152@nixpkgs.nixlore.dev> <160152.rc807157362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160152#discussion_r807852112
X-GitHub-Login: hexagonal-sun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/volk/cpu-features-apple-silicon.patch b/pkgs/development/libraries/volk/cpu-features-apple-silicon.patch
> @@ -0,0 +1,276 @@
> +--- a/cpu_features/CMakeLists.txt.orig

Nice!  That worked great.
