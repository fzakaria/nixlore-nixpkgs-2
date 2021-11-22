From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] arrow-cpp: 6.0.0 -> 6.0.1
Date: Mon, 22 Nov 2021 01:43:35 +0000
Message-ID: <146823.c974998181@nixpkgs.nixlore.dev>
In-Reply-To: <146823@nixpkgs.nixlore.dev>
References: <146823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146823#issuecomment-974998181
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @veprbl I think the issue is jemalloc on aarch64-darwin. Not sure why though. Unfortunately I don't have access to a machine to test this on.

It's already failing on Hydra https://hydra.nixos.org/build/158150169 . I would leave it be for now – it may resolve by itself.
