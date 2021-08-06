From: "critbase" <critbase@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: yabridge 32-bit bitbridge support
Date: Fri, 06 Aug 2021 21:27:04 +0000
Message-ID: <132935.c894527165@nixpkgs.nixlore.dev>
In-Reply-To: <132935@nixpkgs.nixlore.dev>
References: <132935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132935#issuecomment-894527165
X-GitHub-Login: critbase
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Attached are my modifications to the current yabridge definition.
It is *very* hacky, but it seems to build... all up until it gets to the part where it links stuff. There, ld fails (see attached error log).
[yabridge.txt](https://github.com/NixOS/nixpkgs/files/6948017/yabridge.txt)
[yabridge-build-log.txt](https://github.com/NixOS/nixpkgs/files/6948025/yabridge-build-log.txt)
