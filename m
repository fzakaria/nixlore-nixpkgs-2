From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: broaden explicit libc++abi linking for LLVM stdenv
Date: Wed, 03 Aug 2022 06:09:33 +0000
Message-ID: <181485.c1203524448@nixpkgs.nixlore.dev>
In-Reply-To: <181485@nixpkgs.nixlore.dev>
References: <181485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181485#issuecomment-1203524448
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are some breakages apparently caused by this:
- [ ] https://hydra.nixos.org/build/185817635
- [ ] https://hydra.nixos.org/build/185828228
- [ ] https://hydra.nixos.org/build/185842200

(also the same packages on aarch64-darwin)
