From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-sdk-cpp: fix cross compilation, configure for curl with http2
Date: Thu, 21 Jan 2021 11:10:32 +0000
Message-ID: <110307.c764560918@nixpkgs.nixlore.dev>
In-Reply-To: <110307@nixpkgs.nixlore.dev>
References: <110307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110307#issuecomment-764560918
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm this fixes

 - `pkgsCross.aarch64-multiplatform.nix`
 - `pkgsCross.armv7l-hf-multiplatform.nix`
 - `pkgsCross.raspberryPi.nix`

Thanks!
