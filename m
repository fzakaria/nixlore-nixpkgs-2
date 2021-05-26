From: "gytis-ivaskevicius" <gytis-ivaskevicius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Minimal/bootstrappable Linux stdenv
Date: Wed, 26 May 2021 11:36:55 +0000
Message-ID: <123095.c848696176@nixpkgs.nixlore.dev>
In-Reply-To: <123095@nixpkgs.nixlore.dev>
References: <123095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123095#issuecomment-848696176
X-GitHub-Login: gytis-ivaskevicius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here are few risks:
- Support for other architectures (riscv is prob not supported, not sure bout arm)
- For more exotic stuff like osx/windows/bsd we would still rely on the same tarballs?
- There is a lot of work involved to bootstrap something, reproducibility probably would be a pain
