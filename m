From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add OCaml packages
Date: Thu, 19 Aug 2021 12:47:32 +0000
Message-ID: <134657.c901885900@nixpkgs.nixlore.dev>
In-Reply-To: <134657@nixpkgs.nixlore.dev>
References: <134657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134657#issuecomment-901885900
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverted back to capital C because @DieracDelta tried to build `callipyge` but curl returned 404 making Nix error out.
I'm really confused about all this. Mainly because it always seems to work in browsers case-insensitively. `nix store prefetch-file` also works fine.
