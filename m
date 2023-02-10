From: "snoopdouglas" <snoopdouglas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: rustup - OOM with 16GB RAM
Date: Fri, 10 Feb 2023 23:15:56 +0000
Message-ID: <215711.c1426481070@nixpkgs.nixlore.dev>
In-Reply-To: <215711@nixpkgs.nixlore.dev>
References: <215711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/215711#issuecomment-1426481070
X-GitHub-Login: snoopdouglas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I should note that rustup installed for me fine beforehand at 1.25.1, I think because it wasn't attempting to build from source.

As 1GB/thread isn't (I'd imagine) that uncommon, I wonder whether this is indicative of a deeper problem; should derivations that build from source specify minimum system requirements, or moderate their resource usage in some way? The OOM killer took down my WM when running `nixos-rebuild` in this case, meaning I lost some work.
