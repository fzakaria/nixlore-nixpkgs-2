From: "81reap" <81reap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: git: sysconfdir is "$out/etc" on Darwin, but "/etc" on all other platforms
Date: Thu, 08 Oct 2026 13:20:40 +0000
Message-ID: <93784.c6060791198@nixpkgs.nixlore.dev>
In-Reply-To: <93784@nixpkgs.nixlore.dev>
References: <93784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93784#issuecomment-6060791198
X-GitHub-Login: 81reap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe this is the correct long term fix :: https://github.com/NixOS/nixpkgs/pull/571580

I originally thought that a change in nix-darwin will also be needed, but now I think that is a separate issue of nix-darwin not having a `programs.git`. (pr still in WIP, but link :: https://github.com/nix-darwin/nix-darwin/pull/1870)
