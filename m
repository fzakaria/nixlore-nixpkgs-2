From: "rb2k" <rb2k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darwin bootstrap tools compilation issue with custom prefix
Date: Mon, 01 Aug 2022 20:13:49 +0000
Message-ID: <131254.c1201665290@nixpkgs.nixlore.dev>
In-Reply-To: <131254@nixpkgs.nixlore.dev>
References: <131254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/131254#issuecomment-1201665290
X-GitHub-Login: rb2k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmmm... I wonder why 

https://github.com/NixOS/nixpkgs/blob/605bd637bc8eff20cc0eab220f3c9f190603dae6/pkgs/stdenv/darwin/unpack-bootstrap-tools.sh#L16

just attempts the binary patching but then just goes " || true" if it can't.

I'm currently testing that on our internal CI to see what happens until I run my experiments to patch openssl and repackage a clean bootstrap tarball
