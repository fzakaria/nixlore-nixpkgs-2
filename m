From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Too many old Julia versions, 1.5 is not packaged, and all versions fail in tests
Date: Mon, 10 Aug 2020 01:13:26 +0000
Message-ID: <91930.c671127379@nixpkgs.nixlore.dev>
In-Reply-To: <91930@nixpkgs.nixlore.dev>
References: <91930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91930#issuecomment-671127379
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tried it with Julia 1.4 installed with Nix, and as I suspected MKL.jl fails to build due to `ERROR: LoadError: SystemError: opening file "/nix/store/x7jiz74grqbygrpakyznw6piywzgg50l-julia-1.4.1/bin/../share/julia/base/sysimg.jl": Read-only file system`
