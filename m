From: "ashkitten" <ashkitten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: Proton 5.13 does not launch because of steam runtime
Date: Fri, 22 Jan 2021 23:22:26 +0000
Message-ID: <100655.c765740222@nixpkgs.nixlore.dev>
In-Reply-To: <100655@nixpkgs.nixlore.dev>
References: <100655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100655#issuecomment-765740222
X-GitHub-Login: ashkitten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i'm also having a different issue now, which appears to have something to do with your changes to nixpkgs: steamvr fails to work properly with error code 307. according to dmesg, vrcompositor is encountering a segfault `vrcompositor[7846]: segfault at 0 ip 0000000000000000 sp 00007ffcb4c960a8 error 14 cpu 11 in vrcompositor[55c30fd5f000+44a000]`. this happens even if i launch steam with `nix run -f channel:nixos-unstable steam`
