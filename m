From: "Skallwar" <Skallwar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: photoview
Date: Mon, 20 Feb 2023 07:04:43 +0000
Message-ID: <217236.c1436450340@nixpkgs.nixlore.dev>
In-Reply-To: <217236@nixpkgs.nixlore.dev>
References: <217236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217236#issuecomment-1436450340
X-GitHub-Login: Skallwar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes on the gist I try to used buildNpmPackage but it doesn't work I got some `ENOTCACHED` error. That's why there are some fetchurl commented. My technique worked for the first dependency but it hanged for the second one.

I tried to use node2nix afterwards which solved the `ENITCACHED` issue but I need to apply the patch and specify the source and I don't know how to do that on the generated files.

I'm still new to nix so I hope what I wrote makes sense :)
