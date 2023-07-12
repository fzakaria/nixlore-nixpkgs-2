From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Linux 6.4 memory corruption
Date: Wed, 12 Jul 2023 14:43:45 +0000
Message-ID: <242185.c1632660248@nixpkgs.nixlore.dev>
In-Reply-To: <242185@nixpkgs.nixlore.dev>
References: <242185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/242185#issuecomment-1632660248
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Those MM issues are supposed to be fixed in 6.4.3 https://github.com/NixOS/nixpkgs/pull/242785

It's already made its way to the unstable channel at least, so `nix flake update` / `nix-channel --update` and rebuilding should hopefully fix this!
