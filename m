From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] writers: add writeRust and deduplicate binary stripping
Date: Tue, 12 Jan 2021 10:06:10 +0000
Message-ID: <109050.c758548667@nixpkgs.nixlore.dev>
In-Reply-To: <109050@nixpkgs.nixlore.dev>
References: <109050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109050#issuecomment-758548667
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ah, can you also add a test (at least a bin one) into https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/writers/test.nix ? simple would also be cool when you figure out how to use libraries :)

I added a trivial test. The thing with libraries is that the rust world universally uses cargo for that, so if you need libs, you are probably better off using `buildRustPackage` proper.
