From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] nixos-render-docs: add manual html renderer, use it for the nixos manual
Date: Thu, 23 Feb 2023 18:07:27 +0000
Message-ID: <217342.c1442214270@nixpkgs.nixlore.dev>
In-Reply-To: <217342@nixpkgs.nixlore.dev>
References: <217342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217342#issuecomment-1442214270
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pennae yeah sorry for the noise, I've built the Nixpkgs manual because I followed the wrong manual's instructions. It happens they look almost exactly the same and the bookmarks sit next to each other in my browser...

The NixOS manual build works and looks correct on superficial inspection; checked off `x86_64-darwin` in the top post.

We may want to update the [build instructions](https://nixos.org/manual/nixos/unstable/#chap-contributing) for the manual though, because it currently says to build `-A manual.x86_64-linux` or architectures supported by NixOS, which is confusing and not true. Manually adding `x86_64-darwin` to `supportedSystems`  in `release.nix` works fine, but I can't untangle the minimal change required to only affect the manual.
