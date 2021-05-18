From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add bootstrap tools for aarch64-darwin and add to supportedSystems
Date: Tue, 18 May 2021 18:03:40 +0000
Message-ID: <123557.c843408954@nixpkgs.nixlore.dev>
In-Reply-To: <123557@nixpkgs.nixlore.dev>
References: <123557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123557#issuecomment-843408954
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't understand why my hashes don't match what you put here, do you know whats up?
> 
> Maybe we could use the hashes I provided here? [#105026 (comment)](https://github.com/NixOS/nixpkgs/pull/105026#issuecomment-843389914)

IIUC when nix hashes an executable file it uses a nested file format to encode the executable metadata, which affects the hash. It should be the difference between `nix-hash $file` and `nix-hash --flat $file`. The matching hash is non-executable, so it’s a flat hash.
