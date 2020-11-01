From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux: add flavor metadata
Date: Sun, 01 Nov 2020 22:23:54 +0000
Message-ID: <102005.c720161174@nixpkgs.nixlore.dev>
In-Reply-To: <102005@nixpkgs.nixlore.dev>
References: <102005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102005#issuecomment-720161174
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#102395 seems to work. I mean, it fails to evaluate, because `ixgbevf-4.6.1-5.4.73` is marked as broken, but that's probably to be expected. And building `.kernel` evaluates/starts building.

There is `linuxPackages_custom_tinyconfig_kernel` in nixpkgs, which uses `linuxPackages_custom`, which uses `linuxManualConfig`. That didn't break though, because… idk.
