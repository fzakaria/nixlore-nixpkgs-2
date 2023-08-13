From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ladybird: unstable-2023-01-17 -> unstable-2024-03-16
Date: Sun, 13 Aug 2023 16:07:55 +0000
Message-ID: <248456.c1676401352@nixpkgs.nixlore.dev>
In-Reply-To: <248456@nixpkgs.nixlore.dev>
References: <248456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248456#issuecomment-1676401352
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps try using `darwin.apple_sdk_11_0.callPackage` instead of `callPackage` (last bullet at https://nixos.org/manual/nixpkgs/stable/index.html#sec-darwin )
