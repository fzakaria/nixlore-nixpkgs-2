From: "dsalaza4" <dsalaza4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: doas does not cross-compile
Date: Tue, 04 Apr 2023 23:13:54 +0000
Message-ID: <224490.c1496711647@nixpkgs.nixlore.dev>
In-Reply-To: <224490@nixpkgs.nixlore.dev>
References: <224490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224490#issuecomment-1496711647
X-GitHub-Login: dsalaza4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cole-h 

- I was using https://github.com/NixOS/nixpkgs/commit/53dad94e874c9586e71decf82d972dfb640ef044, which triggered the `yacc` error.
- I thought I was at the latest version based on the pkg source code history: https://github.com/NixOS/nixpkgs/commits/nixos-unstable/pkgs/tools/security/doas/default.nix
- When I upgraded to https://github.com/NixOS/nixpkgs/commit/b01f185e4866de7c5b5a82f833ca9ea3c3f72fc4 it worked.

It looks like I'm missing something here 🤔 

Closing this issue!
