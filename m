From: "kloenk" <kloenk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/71] Native support for Apple Silicon
Date: Fri, 09 Apr 2021 15:55:05 +0000
Message-ID: <105026.c816780497@nixpkgs.nixlore.dev>
In-Reply-To: <105026@nixpkgs.nixlore.dev>
References: <105026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105026#issuecomment-816780497
X-GitHub-Login: kloenk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also `compiler-rt-12.0.0-rc5` does not build on my machine. As far as I can tell, this is the same error as `compiler-rt-6`, Which I could not fix. We probably should fix this, as I still cannot build nix master currently and still believe this would be fixed with `clang++ 12`, which needs compiler-rt
