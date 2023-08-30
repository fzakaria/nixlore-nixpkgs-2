From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kernel: Deduplicate availableKernelModules settings
Date: Wed, 30 Aug 2023 11:25:40 +0000
Message-ID: <252216.r1602484274@nixpkgs.nixlore.dev>
In-Reply-To: <252216@nixpkgs.nixlore.dev>
References: <252216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252216#pullrequestreview-1602484274
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`includeDefaultModules` affects all configurations, `all-hardware.nix` isn't included in most configurations.

If I'm not totally misreading this change, this would bloat most systems' initrd unnecessarily.
