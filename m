From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jaxlib: fix darwin build
Date: Sat, 06 Aug 2022 00:30:07 +0000
Message-ID: <184395.c1207104620@nixpkgs.nixlore.dev>
In-Reply-To: <184395@nixpkgs.nixlore.dev>
References: <184395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184395#issuecomment-1207104620
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That should be ok at least from an SDK point of view, we're using the macOS 11.0 SDK here, that's what the `pkgs.darwin.apple_sdk_11_0.stdenv` is about. Hopefully it will just work or require only small changes.
