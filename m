From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bootstrap-tools binaries crash on aarch64 with 64k page size
Date: Sat, 20 Feb 2021 01:29:44 +0000
Message-ID: <112086.c782515692@nixpkgs.nixlore.dev>
In-Reply-To: <112086@nixpkgs.nixlore.dev>
References: <112086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112086#issuecomment-782515692
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is an issue on ppc64le as well, currently we just work around it:

https://github.com/NixOS/nixpkgs/blob/78b2e9829336551d4a401aa88092d6113adbfe9f/lib/systems/platforms.nix#L27-L32
