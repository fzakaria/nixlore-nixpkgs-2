From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] sage: 8.9 -> 9.2
Date: Sun, 25 Oct 2020 05:32:03 +0000
Message-ID: <101447.c716097488@nixpkgs.nixlore.dev>
In-Reply-To: <101447@nixpkgs.nixlore.dev>
References: <101447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101447#issuecomment-716097488
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm having trouble getting this to build locally, but here are a couple things I noticed so far.

- `/nix/store/fydrv699rcrsk8h35n79z2w8cm0iv2lx-sage-with-env-9.2.rc3/bin/sage: line 532: /nix/store/fydrv699rcrsk8h35n79z2w8cm0iv2lx-sage-with-env-9.2.rc3/bin/python3: No such file or directory` -- I guess we need to run `patchShebangs`
- remove `sagenb` from `sagedoc.buildInputs` (in `pkgs/applications/science/math/sage/sagedoc.nix`)
