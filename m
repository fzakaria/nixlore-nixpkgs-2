From: "harryaskham" <harryaskham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix GHC loadArchive clang++ error on macOS
Date: Fri, 14 Jun 2024 22:09:59 +0000
Message-ID: <149942.c2168825455@nixpkgs.nixlore.dev>
In-Reply-To: <149942@nixpkgs.nixlore.dev>
References: <149942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149942#issuecomment-2168825455
X-GitHub-Login: harryaskham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Experiencing the same issue with GHC 9.8.1 on nix-darwin, tried with gcc/clang from each of OSX and nixpkgs in the path. I'll see if patching still works following e.g. https://github.com/NixOS/nixpkgs/pull/149942/commits/e9d090fcd60d3005d2c33db8ac03d8e40ec392b3
