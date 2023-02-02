From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: aarch64-linux: gcc9 -> gcc12
Date: Thu, 02 Feb 2023 00:42:27 +0000
Message-ID: <207135.c1412980856@nixpkgs.nixlore.dev>
In-Reply-To: <207135@nixpkgs.nixlore.dev>
References: <207135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207135#issuecomment-1412980856
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the bootstrap files with GCC 11 are sufficient for https://hydra.nixos.org/job/nixpkgs/staging-next/stdenvBootstrapTools.aarch64-linux.dist to pass, so I prefer it to be done by Hydra if rebuilding with GCC 12 is really necessary.
