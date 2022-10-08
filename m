From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg-full: don't disable rav1e
Date: Sat, 08 Oct 2022 21:13:19 +0000
Message-ID: <194547.c1272398425@nixpkgs.nixlore.dev>
In-Reply-To: <194547@nixpkgs.nixlore.dev>
References: <194547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194547#issuecomment-1272398425
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixpkgs-review` reveals no new failures, macos 10.15 & nixos x86_64. Package builds, nixos aarch64. `pkgsCross.aarch64-multiplatform.ravle` builds, so it shouldn't cause any problems for cross builds.

Though note comments of the commit which disabled it: https://github.com/NixOS/nixpkgs/commit/6cdbde2f0d0cc6b22b1fff9e6d3f3c63aecab171
