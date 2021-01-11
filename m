From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jellyfin-mpv-shim: 1.7.1 -> 1.8.1
Date: Mon, 11 Jan 2021 00:12:21 +0000
Message-ID: <108989.rc554644875@nixpkgs.nixlore.dev>
In-Reply-To: <108989.patch.2480ae09713f@nixpkgs.nixlore.dev>
References: <108989@nixpkgs.nixlore.dev> <108989.patch.2480ae09713f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108989#discussion_r554644875
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/jellyfin-mpv-shim/patches/series b/pkgs/applications/video/jellyfin-mpv-shim/patches/series
> @@ -0,0 +1,2 @@
> +disable-update-check.patch

I don't think this is required at all. We have two patches here which could be easily replaced by substituteInPlace.
