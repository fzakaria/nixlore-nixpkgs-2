From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] remove unfree HDCP blob from arm-trusted-firmware, closes #148890
Date: Tue, 08 Feb 2022 09:59:43 +0000
Message-ID: <158310.c1032422796@nixpkgs.nixlore.dev>
In-Reply-To: <158310@nixpkgs.nixlore.dev>
References: <158310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158310#issuecomment-1032422796
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On an amd64 host with:

`nix-build pkgsCross.aarch64-multiplatform.armTrustedFirmwareRK3399`

1. I have verified that nixpkgs will refuse to continue with NIXPKGS_ALLOW_UNFREE!=1

2. I am currently verifying a with `unfreeIncludeHDCPBlob=false`.  It is a large rebuild (I don't usually work off of `master`) which is why I am doing a crossbuild -- my amd64 machine has 32 cores and 64GB of memory and none of my arm64 machines are anywhere close to that.  It should be done by morning.
