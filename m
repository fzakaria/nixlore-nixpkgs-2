From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: v8 fails to build on darwin
Date: Fri, 12 Aug 2022 10:40:23 +0000
Message-ID: <158076.c1212972402@nixpkgs.nixlore.dev>
In-Reply-To: <158076@nixpkgs.nixlore.dev>
References: <158076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158076#issuecomment-1212972402
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yeongsheng-tan Not sure if anything improved since my post https://github.com/NixOS/nixpkgs/issues/158076#issuecomment-1056771307

I could not reproduce @YorikSar 's fix on my side, but maybe I'm missing something - a link to a patch/commit would be useful.

The only change since then is that with https://github.com/NixOS/nixpkgs/pull/176661 you don't need to disable the tracing feature if you use `darwin.apple_sdk_11_0.callPackage pkgs/development/libraries/v8 {}`. But otherwise I haven't seen any solution to https://github.com/NixOS/nixpkgs/issues/158076#issuecomment-1036146135
