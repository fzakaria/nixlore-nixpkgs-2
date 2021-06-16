From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package DaVinci Resolve
Date: Wed, 16 Jun 2021 05:28:02 +0000
Message-ID: <94032.c862051210@nixpkgs.nixlore.dev>
In-Reply-To: <94032@nixpkgs.nixlore.dev>
References: <94032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94032#issuecomment-862051210
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are at least two possible workarounds : using buildFHS or similar to fake a FHS distribution (no more patchelf), this post apparently had a working solution back then https://discourse.nixos.org/t/fixup-phase-cant-find-libcuda-so-1-build-abort-how-to-provide-dummy-libcuda-so-1/9541/8

The second solution is maybe to use a patched patchelf that keeps more space using the values provided here https://github.com/NixOS/patchelf/issues/62#issuecomment-148371980
