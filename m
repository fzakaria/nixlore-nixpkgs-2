From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/systems: add x86_64-darwin hostPlatform
Date: Wed, 10 Nov 2021 19:52:53 +0000
Message-ID: <145407.c965690620@nixpkgs.nixlore.dev>
In-Reply-To: <145407@nixpkgs.nixlore.dev>
References: <145407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145407#issuecomment-965690620
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for people on M1, if you could do something like, `nix-build -A pkgsCross.x86_64-darwin.hello`, and ensure that the hello binary is a x86_64 darwin build (e.g. `file ./result/bin/hello`)
