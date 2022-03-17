From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octave-kernel: 0.32.0 -> 0.34.2
Date: Thu, 17 Mar 2022 01:02:41 +0000
Message-ID: <164189.c1069796211@nixpkgs.nixlore.dev>
In-Reply-To: <164189@nixpkgs.nixlore.dev>
References: <164189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164189#issuecomment-1069796211
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, plotting works fine for me with `0.32.0`.

I'm just realizing that the example code I gave before doesn't seem to produce a graphics-ready notebook in either case:
```
$(nix-build -E 'with import <nixpkgs> {}; jupyter.override { definitions = { octave = octave-kernel.definition; }; }')/bin/jupyter-notebook
```
But, the new version seems to work fine for text outputs.
