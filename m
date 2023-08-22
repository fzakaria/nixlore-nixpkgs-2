From: "dantefromhell" <dantefromhell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sddm: 0.19.0 -> 0.20.0
Date: Tue, 22 Aug 2023 13:03:28 +0000
Message-ID: <239389.c1688147797@nixpkgs.nixlore.dev>
In-Reply-To: <239389@nixpkgs.nixlore.dev>
References: <239389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239389#issuecomment-1688147797
X-GitHub-Login: dantefromhell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sadly/ weirdly `services.xserver.displayManager.sddm` has no `package` option [1], so when running `NixOS-23.05` sddm-0.20.0 is not available.

Will `sddm-0.20.0` be "backported" (I hope that's the correct term) to `23.05`?

Instead the package to use is hardcoded https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/x11/display-managers/sddm.nix#L10
