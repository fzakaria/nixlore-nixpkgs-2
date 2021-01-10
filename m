From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: texinfo: texinfoInteractive t/malformed-split.sh hangs
Date: Sun, 10 Jan 2021 08:07:05 +0000
Message-ID: <108675.c757435848@nixpkgs.nixlore.dev>
In-Reply-To: <108675@nixpkgs.nixlore.dev>
References: <108675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108675#issuecomment-757435848
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> #108708 did not fix this.

Hmm, I just double-checked and it does fix it for me: hangs on `66dc4881b2f6b8415d2afaaa178f481b660c7a52^` and succeeds on `66dc4881b2f6b8415d2afaaa178f481b660c7a52`.

I have to actually `nixos-rebuild switch` for the fix to take effect, though: updating the nixpkgs used by `nix-build` isn't sufficient.
