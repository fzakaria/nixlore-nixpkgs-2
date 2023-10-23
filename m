From: "edef1c" <edef1c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixVersion.nix_2_3: Remove
Date: Mon, 23 Oct 2023 18:19:48 +0000
Message-ID: <204371.c1775762743@nixpkgs.nixlore.dev>
In-Reply-To: <204371@nixpkgs.nixlore.dev>
References: <204371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204371#issuecomment-1775762743
X-GitHub-Login: edef1c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

zstd decompression support for Nix 2.3 isn't a lot of work; I'm not sure I understand why that option wasn't taken more seriously. I've implemented it in https://github.com/NixOS/nix/pull/9221, aiming for simplicity over performance.
If there is interest, I'm happy to optimise it for speed.
