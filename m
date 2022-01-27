From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] teams: Adds Darwin
Date: Thu, 27 Jan 2022 14:54:21 +0000
Message-ID: <157006.c1023293275@nixpkgs.nixlore.dev>
In-Reply-To: <157006@nixpkgs.nixlore.dev>
References: <157006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157006#issuecomment-1023293275
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interestingly, I needed to wrap the `teams` binary with `makeWrapper` because a simple symlink failed.

What is the recommended way to include binaries to `$out/bin`:
- Symlinking or
- wrapping?
