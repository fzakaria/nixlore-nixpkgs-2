From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/release: Add some static interpreters and tools
Date: Tue, 15 Nov 2022 15:28:59 +0000
Message-ID: <201331.c1315475341@nixpkgs.nixlore.dev>
In-Reply-To: <201331@nixpkgs.nixlore.dev>
References: <201331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201331#issuecomment-1315475341
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it would make more sense to put this in release-cross.nix?  Since `pkgsStatic` is just cross-compilation (at least on Linux), and it already has a structure for this.
