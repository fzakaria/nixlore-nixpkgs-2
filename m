From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Zig Issue Tracking
Date: Fri, 08 Sep 2023 00:16:35 +0000
Message-ID: <248016.c1710912922@nixpkgs.nixlore.dev>
In-Reply-To: <248016@nixpkgs.nixlore.dev>
References: <248016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248016#issuecomment-1710912922
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If the idea is to reuse the current one, it will require at least some form of platform detection, possibly mapping the platform description of Nixpkgs to a set of obscure Zig flags.

This sounds like what I was expecting, I think rust is also doing something similar with environment variables.

> What if the current `zig_0_x.hook` is not spliceable?

I hope it is, having a matrix of flattened attributes just feels bad and tedious.
