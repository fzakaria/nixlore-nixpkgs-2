From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php80Extensions.protobuf: 3.21.4 -> 3.21.5
Date: Sat, 13 Aug 2022 23:02:46 +0000
Message-ID: <186364.c1214243113@nixpkgs.nixlore.dev>
In-Reply-To: <186364@nixpkgs.nixlore.dev>
References: <186364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186364#issuecomment-1214243113
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Again, ofborg thinks this is not built on darwin - but it is.

https://gist.github.com/GrahamcOfBorg/59ae31b15eeda43f0b5093a1c53b1177
https://hydra.nixos.org/jobset/nixpkgs/trunk/jobs-tab?filter=php80Extensions
https://hydra.nixos.org/jobset/nixpkgs/trunk/jobs-tab?filter=php81Extensions

Looks like `buildPecl` doesn't set `meta.platforms` so it defaults to `x86_64-linux` only.
