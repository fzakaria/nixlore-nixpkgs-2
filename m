From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/tsm-client: migrate to freeform settings (RFC42)
Date: Wed, 22 Nov 2023 14:16:31 +0000
Message-ID: <253428.c1822856242@nixpkgs.nixlore.dev>
In-Reply-To: <253428@nixpkgs.nixlore.dev>
References: <253428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253428#issuecomment-1822856242
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased onto current `nixos-unstable` and added three commits that employ some of the more recent additions to nixpkgs library functions to simplify the code a bit:

* use `lib.lists.allUnique` to drop `checkIUnique` in the `tsm-client` module,
* use `lib.meta.getExe'` for the `dsmc` binary in the tsm backup service,
* use `lib.options.mkPackageOption` for package options in the `tsm-client` module.

Tests still pass.

Is there anything I can do that might help getting this merged?
