From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 1Password doesn't work on Darwin / macOS
Date: Thu, 08 May 2025 12:49:16 +0000
Message-ID: <254944.c2862940045@nixpkgs.nixlore.dev>
In-Reply-To: <254944@nixpkgs.nixlore.dev>
References: <254944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/254944#issuecomment-2862940045
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added a nix-darwin module for managing 1Password GUI that should fix this at https://github.com/nix-darwin/nix-darwin/pull/1438

I also made a Nixpkgs PR to mark 1Password GUI as no longer broken at https://github.com/NixOS/nixpkgs/pull/405228
