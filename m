From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghc won't bootstrap on aarch64-linux anymore
Date: Sat, 10 Oct 2020 12:35:23 +0000
Message-ID: <97407.c706542579@nixpkgs.nixlore.dev>
In-Reply-To: <97407@nixpkgs.nixlore.dev>
References: <97407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97407#issuecomment-706542579
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, the I suspect the machine maintainers might be very busy, so in the meantime let's [try cachix](https://app.cachix.org/cache/vcunat) (but note [this installation hint](https://github.com/cachix/feedback/issues/16)).  For now I uploaded the finished step:
```
/nix/store/ky2gp7mg828vcygi9d82q2prqcxql1pw-ghc-8.6.5-binary
```
as all followup ones fail very fast and incomplete builds are probably not as easy to share (though I can try if you want them).
