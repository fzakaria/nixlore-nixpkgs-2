From: "DeeUnderscore" <DeeUnderscore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cataclysm-dda-git: 2022-08-20 -> 2023-08-09-1243
Date: Sat, 12 Aug 2023 13:50:54 +0000
Message-ID: <248163.c1675925083@nixpkgs.nixlore.dev>
In-Reply-To: <248163@nixpkgs.nixlore.dev>
References: <248163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248163#issuecomment-1675925083
X-GitHub-Login: DeeUnderscore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the fixes.

It looks like [x86_64-darwin is failing now](https://logs.ofborg.org/?attempt_id=3ba95265-65cc-4139-b537-77dd448b2627&key=nixos%2Fnixpkgs.248163). I am unfortunately not familiar with the Mac stuff here. We do set `OSX_MIN`, which [upstream dropped from the Makefile](https://github.com/CleverRaven/Cataclysm-DDA/commit/ad52638d9e35fc05a5b379cc5aaf1a165fae4a39), but I'm not sure if that's connected, or if Nixpkgs just tries too build against a too-old OS version in general.
