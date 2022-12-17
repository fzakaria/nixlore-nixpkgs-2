From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Compressed firmware
Date: Sat, 17 Dec 2022 18:45:01 +0000
Message-ID: <172820.c1356382984@nixpkgs.nixlore.dev>
In-Reply-To: <172820@nixpkgs.nixlore.dev>
References: <172820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172820#issuecomment-1356382984
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Those, AFAIK, should be handled by the kernel, so I'm not 100% sure this is the same. It is odd that the kernel wouldn't be able to use the compressed firmware files, if that is the case.

The ones I was talking about were for use with [`tqftpserv`](https://github.com/NixOS/mobile-nixos/pull/511/commits/db579e2f75164524248bab381653377b5549f1f7), and [`pd-mapper`](https://github.com/NixOS/mobile-nixos/pull/511/commits/984e4ceab582907fdadcc17c7644fcc6face815a).
