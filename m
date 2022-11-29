From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.tensorflow: fix build on aarch64-darwin
Date: Tue, 29 Nov 2022 17:14:27 +0000
Message-ID: <203417.c1331002681@nixpkgs.nixlore.dev>
In-Reply-To: <203417@nixpkgs.nixlore.dev>
References: <203417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203417#issuecomment-1331002681
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I gave up on remote-building it on `x86_64-darwin` with ofborg. I continue running into the same issue as @risicle describes here https://github.com/NixOS/nixpkgs/pull/201997#issuecomment-1328251696, which is probably a sdk related issue according to @toonn.

Since, this is not easily fixable, I marked it as broken on `x86_64-darwin` and propose to fix it in a separate pull request.

The good news is that the build now works on `aarch64-darwin`.
