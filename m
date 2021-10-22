From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv.mkDerivation: default meta.mainProgram to pname
Date: Fri, 22 Oct 2021 09:01:15 +0000
Message-ID: <142474.c949426643@nixpkgs.nixlore.dev>
In-Reply-To: <142474@nixpkgs.nixlore.dev>
References: <142474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142474#issuecomment-949426643
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The defaulting happens here: https://github.com/NixOS/nix/blob/4a2b7cc68c7d11ec126bc412ffea838e629345af/src/nix/app.cc#L88-L91

That is experimental code and it is not the name=pname+version logic, fwiw.
