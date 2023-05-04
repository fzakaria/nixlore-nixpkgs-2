From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.scipy can't be build with other blasProvider than openBlas
Date: Thu, 04 May 2023 19:48:23 +0000
Message-ID: <206866.c1535322183@nixpkgs.nixlore.dev>
In-Reply-To: <206866@nixpkgs.nixlore.dev>
References: <206866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/206866#issuecomment-1535322183
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `-Dblas=${blas.implementation}`

Shouldn't it just be `-Dblas=cblas` to make use of https://github.com/NixOS/nixpkgs/blob/27ccf0e793bfec2ffd9298f53ade75849b581f29/pkgs/build-support/alternatives/blas/default.nix#L137-L141

I haven't touched `build-support/alternatives` before though, so I've no idea how this works
