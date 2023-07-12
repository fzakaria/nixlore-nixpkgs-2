From: "dpetran" <dpetran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: foundationdb java client native library missing
Date: Wed, 12 Jul 2023 03:36:59 +0000
Message-ID: <242576.c1631799465@nixpkgs.nixlore.dev>
In-Reply-To: <242576@nixpkgs.nixlore.dev>
References: <242576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/242576#issuecomment-1631799465
X-GitHub-Login: dpetran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a couple of points I'm confused on:
1. I thought the `foundationdb.package = pkfs.fdbPackages.foundationdb71;` would install the foundationdb71 package, but after I do that the libfdb_c.so nix store path is missing. When I create a shell that uses the foundationdb71 package, the libfdb_c.so nix store path is created. Why doesn't the service definition install the whole package?
2. Shouldn't the package definition properly set the LD_LIBRARY_PATH variable so that it's available to any program that wants to use it?
