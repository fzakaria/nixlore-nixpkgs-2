From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Compressed firmware
Date: Fri, 13 May 2022 14:09:40 +0000
Message-ID: <172820.c1126097696@nixpkgs.nixlore.dev>
In-Reply-To: <172820@nixpkgs.nixlore.dev>
References: <172820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172820#issuecomment-1126097696
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> - `-C crc32` embeds a crc32 checksum in the `xz` output and verifies it on unpacking.

This one is actually mandatory (the kernel doesn't support the default crc64, only crc32 and "none").  I had it in the version of the patch I tested, but not the one I PRed.  Thanks for catching!
