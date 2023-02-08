From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/luksroot: build pbkdf2-sha512 binary in its own derivation
Date: Wed, 08 Feb 2023 04:46:27 +0000
Message-ID: <215243.c1421994699@nixpkgs.nixlore.dev>
In-Reply-To: <215243@nixpkgs.nixlore.dev>
References: <215243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215243#issuecomment-1421994699
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just found that we do not have a test for yubikeySupport yet, no wonder this wasn't caught earlier.
We do have infrastructure for emulating canokey in qemu, but not yubikey, at least we can have a build test.
