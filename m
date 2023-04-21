From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.llvm-ffi: set LLVM
Date: Fri, 21 Apr 2023 21:50:25 +0000
Message-ID: <227424.c1518365223@nixpkgs.nixlore.dev>
In-Reply-To: <227424@nixpkgs.nixlore.dev>
References: <227424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227424#issuecomment-1518365223
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, that’s correct please remove the package from `broken.yaml`, because `hackage-packages.nix` is an auto generated file. Also `hydraPlatforms = lib.platforms.none;` line above the broken line should also be deleted.

I am not 100% certain about the LLVM override. @sternenseemann is that okay this way?
