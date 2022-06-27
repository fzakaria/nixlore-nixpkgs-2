From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GCC Cross Compiler Strip
Date: Mon, 27 Jun 2022 20:37:47 +0000
Message-ID: <109295.c1167863160@nixpkgs.nixlore.dev>
In-Reply-To: <109295@nixpkgs.nixlore.dev>
References: <109295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109295#issuecomment-1167863160
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I tried cross-compiling a minimal all-stripped armv7l NixOS image and tested it a bit on a Raspberry PI 2, and it boots and works without any issue. Note that comments in compilers' `default.nix` state:

> Strip kills static libs of other archs (hence no cross)

I'm not sure how to test that.
