From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arm-trusted-firmware: set unfree only if hdcp.bin is used; otherwise delete it before building
Date: Tue, 31 May 2022 00:59:14 +0000
Message-ID: <174691.c1141568445@nixpkgs.nixlore.dev>
In-Reply-To: <174691@nixpkgs.nixlore.dev>
References: <174691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174691#issuecomment-1141568445
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For completeness, to cover the `platformCanUseHDCPBlob=false` case:

@ofborg build pkgsCross.aarch64-multiplatform.armTrustedFirmwareAllwinner

And the `buildPlatform`-side tooling, which has a somewhat-different build path:

@ofborg build pkgsCross.armTrustedFirmwareTools

That should cover the important stuff.
