From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python311Packages.httpx fails to build
Date: Mon, 31 Oct 2022 01:21:28 +0000
Message-ID: <198533.c1296424385@nixpkgs.nixlore.dev>
In-Reply-To: <198533@nixpkgs.nixlore.dev>
References: <198533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/198533#issuecomment-1296424385
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR above should fix the error in the gist, but I don't have an x86_64-linux machine to test if `httpx` is fixed completely. I see that it's failing for other unrelated reasons on my aarch64-linux machine. Because of the number of dependencies on `ruamel-yaml-clib`, I had to target staging, so it will take awhile to make it to stabler channels.
