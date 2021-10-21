From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv.mkDerivation: default meta.mainProgram to pname
Date: Thu, 21 Oct 2021 18:57:02 +0000
Message-ID: <142474.c948912245@nixpkgs.nixlore.dev>
In-Reply-To: <142474@nixpkgs.nixlore.dev>
References: <142474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142474#issuecomment-948912245
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `drv.pname` is a way better default than `builtins.parseDrvName drv.name`

Agreed, but if that's the case shouldn't this be done in Nix rather than Nixpkgs? This isn't quite setting the default, it's setting it explicitly for every package with a pname
