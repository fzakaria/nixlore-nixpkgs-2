From: "vobloeb" <vobloeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LLVM 12
Date: Wed, 17 Mar 2021 18:45:02 +0000
Message-ID: <116629.c801324595@nixpkgs.nixlore.dev>
In-Reply-To: <116629@nixpkgs.nixlore.dev>
References: <116629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116629#issuecomment-801324595
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, LLVM `12.0.0-rcX` is not enough

I tested with `12.0.0-rc.2` and the key commit https://github.com/llvm/llvm-project/commit/81a9707723845a5b880245da24633c519493205c seems not included into `12.0.0-rc.3`

You have to either
* wait for `12.0.0-final`
* compile LLVM `master` now
* cherry-pick https://github.com/llvm/llvm-project/commit/81a9707723845a5b880245da24633c519493205c to `11.0.1` or `12.0.0-rc.3` 

related https://github.com/NixOS/nixpkgs/issues/114828
