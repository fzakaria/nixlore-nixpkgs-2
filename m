From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust: add mips64el to list of bootstrap tarballs
Date: Tue, 01 Mar 2022 03:22:42 +0000
Message-ID: <162070.c1054959741@nixpkgs.nixlore.dev>
In-Reply-To: <162070@nixpkgs.nixlore.dev>
References: <162070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162070#issuecomment-1054959741
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Western Semiconductor has offered to donate ...

I'd open an issue in https://github.com/NixOS/nixos-org-configurations or email foundation@nixos.org

___

Same as #161165, lets wait until this is useful to merge it.

Also if this is merged when we have a newer version of rust in staging/staging-next (as we do currently, 1.59) we'll end up with a hash mismatch for the `mips64el-unknown-linux-gnuabi64` bootstrap when the newer version is merged to master.
