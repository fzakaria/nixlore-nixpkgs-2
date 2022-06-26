From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hercules-ci-cnix-store fails to build on aarch64-darwin
Date: Sun, 26 Jun 2022 11:43:49 +0000
Message-ID: <179151.c1166505654@nixpkgs.nixlore.dev>
In-Reply-To: <179151@nixpkgs.nixlore.dev>
References: <179151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179151#issuecomment-1166505654
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The linked commit and `master` suffer from https://github.com/NixOS/nixpkgs/issues/175875, so let's fix that first and get ghc in the cache: https://github.com/NixOS/nixpkgs/pull/179181
