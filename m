From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: Use proper absolute path in haskell builds
Date: Thu, 21 Jul 2022 08:52:42 +0000
Message-ID: <182023.c1191222355@nixpkgs.nixlore.dev>
In-Reply-To: <182023@nixpkgs.nixlore.dev>
References: <182023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182023#issuecomment-1191222355
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dsp I fixed up your `flake.nix` gist to at least get `fb-stubs` compiling:

https://gist.github.com/cdepillabout/3be567c1ac4a70452cb59e0b928d64bc

It will take more work to get `hsthrift` building, since `hsthrift` has a bunch of dependencies from that repo that you'll also need to get working, but this gist should be a good starting point.

There are a bunch of ways you could clean it up as well, but it should at least be good to get you started.
