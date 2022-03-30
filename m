From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl: fix mips64 abi detection when not cross compiling
Date: Wed, 30 Mar 2022 02:17:57 +0000
Message-ID: <165746.c1082547104@nixpkgs.nixlore.dev>
In-Reply-To: <165746@nixpkgs.nixlore.dev>
References: <165746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165746#issuecomment-1082547104
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If you haven't already, you should update `pkgs/top-level/release-cross.nix` so that Hydra cross builds `linuxCommon` packages for mipsel platforms.

Ah, that's exactly what I was looking for.  Thanks!
