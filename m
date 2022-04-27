From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.network_cmds: switch openssl to libressl
Date: Wed, 27 Apr 2022 13:37:33 +0000
Message-ID: <170454.c1111014339@nixpkgs.nixlore.dev>
In-Reply-To: <170454@nixpkgs.nixlore.dev>
References: <170454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170454#issuecomment-1111014339
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If the breakages we're seeing (which for whatever reason aren't reproducing for me) are unrelated to this PR, is there anything that we still need to do on this? It'd be nice to get this unbroken somewhat soon. Broken `network_cmds` breaks `libtpms` which breaks `swtpm` which breaks TPM on `qemu`, which breaks booting Windows 11 on Mac.
