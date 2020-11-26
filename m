From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apple_sdk: 10.12 -> 10.13
Date: Thu, 26 Nov 2020 22:20:21 +0000
Message-ID: <101940.c734495484@nixpkgs.nixlore.dev>
In-Reply-To: <101940@nixpkgs.nixlore.dev>
References: <101940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101940#issuecomment-734495484
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hard to say anything specific. Just in general these components are often only partially opensourced and the fact that we don't use xcode or whatever apple uses internally makes things usually a bit more complicated compared to projects with an actual opensource community.

For reference this where the changes for 10.12 https://github.com/NixOS/nixpkgs/pull/56744 (https://github.com/NixOS/nixpkgs/commit/e6f7f2928f668262577125290dc90ad8df12e724).

Updating [CF](https://github.com/NixOS/nixpkgs/blob/d3badf3b435f423ed666a694af4cf1f301a898a9/pkgs/os-specific/darwin/swift-corelibs/corefoundation.nix) is probably one of the main things that's missing, along with some other core parts like Libc, Libsystem, etc. Those will probably drive most of the other changes needed based on what problems arise from updating those.
