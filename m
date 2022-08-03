From: "spacekitteh" <spacekitteh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] indi: update and fix dependencies
Date: Wed, 03 Aug 2022 00:36:16 +0000
Message-ID: <176839.c1203351893@nixpkgs.nixlore.dev>
In-Reply-To: <176839@nixpkgs.nixlore.dev>
References: <176839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176839#issuecomment-1203351893
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hjones2199 why is `indi-firmware.nix` separate from `indi-3rdparty.nix`? It introduces a lot of weirdness with the udev rules, and the test for x64 is moot because fxload should work on any linux system.
