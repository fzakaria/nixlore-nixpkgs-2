From: "busti" <busti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Help with building qtbase for aarch64-darwin
Date: Mon, 04 Jul 2022 20:07:33 +0000
Message-ID: <174008.c1174239501@nixpkgs.nixlore.dev>
In-Reply-To: <174008@nixpkgs.nixlore.dev>
References: <174008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/174008#issuecomment-1174239501
X-GitHub-Login: busti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am having similar problems while trying to compile skia. Apparently `simd.h` is a part of `darwin.apple_sdk.frameworks.MetalKit` but adding that to the shell env yields no change.  

EDIT: Turns out the missing package was `darwin.apple_sdk.frameworks.AVFoundation`
