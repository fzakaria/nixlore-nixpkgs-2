From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-22.05] faad2: 2.10.0 -> 2.10.1
Date: Sun, 23 Oct 2022 13:02:39 +0000
Message-ID: <197272.r1152307117@nixpkgs.nixlore.dev>
In-Reply-To: <197272@nixpkgs.nixlore.dev>
References: <197272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197272#pullrequestreview-1152307117
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Builds `gst_all_1.gst-plugins-bad` & `mpd` on macos 10.15, nixos x86_64 & aarch64. `vlc` on nixos x86_64.

`pkgsStatic`, `pkgsMusl`, & `pkgsCross.aarch64-multiplatform` variants build.

Bump is extremely minimal, only seems to include important-looking bugfixes.

Reviewed-by: risicle <risicle@users.noreply.github.com>
