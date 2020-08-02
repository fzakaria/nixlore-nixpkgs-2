From: "Zhen-hao" <Zhen-hao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python37Packages.onnx libstdc++.so.6: version `GLIBCXX_3.4.26' not found
Date: Sun, 02 Aug 2020 19:00:32 +0000
Message-ID: <94443.c667711737@nixpkgs.nixlore.dev>
In-Reply-To: <94443@nixpkgs.nixlore.dev>
References: <94443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94443#issuecomment-667711737
X-GitHub-Login: Zhen-hao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know if this can be solved in the package itself. 
I managed solve this in a nix shell by adding `export LD_LIBRARY_PATH=${pkgs.stdenv.cc.cc.lib}/lib:$LD_LIBRARY_PATH` to the `shellHook`.

feel free to close this one.
