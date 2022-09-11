From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-prefetch: fix prefetching when using the hash key
Date: Sun, 11 Sep 2022 03:42:37 +0000
Message-ID: <190735.c1242878665@nixpkgs.nixlore.dev>
In-Reply-To: <190735@nixpkgs.nixlore.dev>
References: <190735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190735#issuecomment-1242878665
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zowoq Can you try with https://github.com/msteen/nix-prefetch/commit/fbe879e36f9c550e9ddc4ce5acc99ad405f80400 applied instead? This fixes prefetching that expression, but I want to make sure I didn't break anything else in the process. (I believe) this fixes the original issue properly, as opposed to the original patch that just happened to work in the cases hexa and I tested. Thanks!
