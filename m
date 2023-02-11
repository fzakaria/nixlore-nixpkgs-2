From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: rustup - OOM with 16GB RAM
Date: Sat, 11 Feb 2023 20:07:37 +0000
Message-ID: <215711.c1426866584@nixpkgs.nixlore.dev>
In-Reply-To: <215711@nixpkgs.nixlore.dev>
References: <215711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/215711#issuecomment-1426866584
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If the build requires much more ram per build core than what it's "common" we can also in general reduce parallelism. Most of the time rustup will be build in CI anyway.
