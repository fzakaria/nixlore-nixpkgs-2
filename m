From: "McSinyx" <McSinyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: 7.2.0 -> 7.2.1
Date: Fri, 07 Apr 2023 08:42:30 +0000
Message-ID: <224976.c1500077988@nixpkgs.nixlore.dev>
In-Reply-To: <224976@nixpkgs.nixlore.dev>
References: <224976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224976#issuecomment-1500077988
X-GitHub-Login: McSinyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting the following error on both 7.2.{0,1} on nixpkgs-unstable on Guix:

    qemu-system-x86_64: symbol lookup error: /nix/store/0zcwhj24c06a6wjp8r4ry4k0rvkzyrib-harfbuzz-7.0.1/lib/libharfbuzz.so.0: undefined symbol: FT_Get_Transform

Edit: filed GH-225133 as suggested by maintainer.
