From: "fedeinthemix" <fedeinthemix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Xyce 7.4 (second attempt)
Date: Tue, 08 Feb 2022 14:55:32 +0000
Message-ID: <155108.c1032698327@nixpkgs.nixlore.dev>
In-Reply-To: <155108@nixpkgs.nixlore.dev>
References: <155108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155108#issuecomment-1032698327
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, interesring as it builds on my system
```
...
shrinking RPATHs of ELF executables and libraries in /nix/store/r33cky2fd5slgwbm1v1va5x8xki5p4vj-xyce-7.4.0-doc
strip is /nix/store/wzmzjrpaxfrsjc37v1km8blkxqwkdgg6-gfortran-wrapper-9.3.0/bin/strip
patching script interpreter paths in /nix/store/r33cky2fd5slgwbm1v1va5x8xki5p4vj-xyce-7.4.0-doc
checking for references to /build/ in /nix/store/r33cky2fd5slgwbm1v1va5x8xki5p4vj-xyce-7.4.0-doc...
/nix/store/l5g501109nb5xpirybcp3a7zsjnyg96a-xyce-7.4.0
```
However, this is with a checkout a few weeks old (my commits on top of `b1ac54ae9be759a5254512d3794ccf198bd81eb6`).

Is there a way to see more of the failure log?
