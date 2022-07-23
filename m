From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: apple-m1 compiler optimisations for aarch64-darwin?
Date: Sat, 23 Jul 2022 19:24:51 +0000
Message-ID: <166401.c1193176483@nixpkgs.nixlore.dev>
In-Reply-To: <166401@nixpkgs.nixlore.dev>
References: <166401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166401#issuecomment-1193176483
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Main blocker rn would be we can't upgrade the LLVM in the bootstraptools currently, relevant information linked from [this PR](https://github.com/NixOS/nixpkgs/pull/182058).
