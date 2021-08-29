From: "womfoo" <womfoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libaom: disable NEON on armv7l
Date: Sun, 29 Aug 2021 08:54:30 +0000
Message-ID: <136079.c907755284@nixpkgs.nixlore.dev>
In-Reply-To: <136079@nixpkgs.nixlore.dev>
References: <136079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136079#issuecomment-907755284
X-GitHub-Login: womfoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes it does have NEON and but I couldn't compile with our gcc flags. I usually build sd_images via the armv7l-hf-multiplatform platform which I assume most people who cross-compile also use.

The gcc wrapper for this platform indicate that we have the same compromises used by Debian:
https://github.com/NixOS/nixpkgs/blob/9a5c4b119d7717bc9a418ccf7fbfb9d32bb9b326/lib/systems/platforms.nix#L338-L341

BTW low level opcodes are outside of my comfort zone and could be wrong. I just want to have access to downstream dependencies :smile:
