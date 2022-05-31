From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arm-trusted-firmware: set unfree only if hdcp.bin is used; otherwise delete it before building
Date: Tue, 31 May 2022 00:55:03 +0000
Message-ID: <174691.c1141566830@nixpkgs.nixlore.dev>
In-Reply-To: <174691@nixpkgs.nixlore.dev>
References: <174691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174691#issuecomment-1141566830
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually you need to

@ofborg build pkgsCross.aarch64-multiplatform.armTrustedFirmwareRK3399

I think ofborg runs with `NIXPKGS_ALLOW_UNFREE=1`.
