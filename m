From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] glibc: 2.32-35 -> 2.33-42
Date: Wed, 30 Jun 2021 19:01:37 +0000
Message-ID: <111616.c871653445@nixpkgs.nixlore.dev>
In-Reply-To: <111616@nixpkgs.nixlore.dev>
References: <111616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111616#issuecomment-871653445
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wanted to avoid repeating the gcc LTO problem on future glibc updates.  I found a hack that seems to work well and it's probably even simpler than updating all the bootstrap tools (every time), so I'd personally go that way instead.  What do you think?  https://github.com/vcunat/nixpkgs/commits/p/glibc-2.33

(I tested building stdenv on x86_64 and aarch64.)
