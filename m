From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] anbox: fixes and upgrades
Date: Sat, 05 Jun 2021 05:02:05 +0000
Message-ID: <125600.c855184240@nixpkgs.nixlore.dev>
In-Reply-To: <125600@nixpkgs.nixlore.dev>
References: <125600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125600#issuecomment-855184240
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The license issue comes from the fact that the adb package we use comes from the Android SDK, which *it* requires an EULA to be agreed. See the comment I left on the other PR for a solution :).

Note that this also is an issue for aarch64-linux. No fastboot, no adb. The SDK is only produced for x86_64-linux!
