From: "pmiddend" <pmiddend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] CrystFEL: support aarch64-linux and HDF5 on Darwin
Date: Wed, 08 Mar 2023 08:01:12 +0000
Message-ID: <218968.c1459689867@nixpkgs.nixlore.dev>
In-Reply-To: <218968@nixpkgs.nixlore.dev>
References: <218968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218968#issuecomment-1459689867
X-GitHub-Login: pmiddend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 Thanks for the review and for pressing me on the meson patch thingy. The patch is actually in meson's "wrapdb" from where I shamelessly copied it from.

Now it's downloaded from there. I'm not sure about the new `postUnpack` attribute though. The problem was that wrapdb doesn't give you a patch file, but a zip archive with `libccp4-8.0.0/meson.build` in it, so I opted for the `fetchzip` + `cp` option. Does that seem fine with you?
