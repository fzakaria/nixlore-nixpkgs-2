From: "GeopJr" <GeopJr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] crystal: 1.2 -> 1.7
Date: Sat, 22 Oct 2022 22:07:03 +0000
Message-ID: <195606.c1287930124@nixpkgs.nixlore.dev>
In-Reply-To: <195606@nixpkgs.nixlore.dev>
References: <195606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195606#issuecomment-1287930124
X-GitHub-Login: GeopJr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also I'm still not super-convinced about compiling it in release mode, as [straight-shoota mentioned](https://github.com/crystal-lang/crystal/issues/12592#issuecomment-1275389912):

> And I don't think the compiler itself needs to be built in release mode. (though it might be relevant which LLVM version it uses)

It does take awfully long to compile the compiler AND the compiler spec AND run them when release mode is on.
