From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: epgstation crashes on startup
Date: Sun, 13 Feb 2022 17:43:03 +0000
Message-ID: <157148.c1038291074@nixpkgs.nixlore.dev>
In-Reply-To: <157148@nixpkgs.nixlore.dev>
References: <157148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157148#issuecomment-1038291074
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I finally got a working PR for EPGStation v2 at #159865. There are a some incompatibilities with the current version, so it's probably best to try it out in a separate nixos-container (or create a backup).

The changes are outlined in the following release notes:

https://github.com/NixOS/nixpkgs/pull/159865/files#diff-c4e7867373180169c0f6ba7aaa78186824f470175414d11efb7e72ad900fa666
