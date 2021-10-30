From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5.qtlottie: init at 5.15.2
Date: Sat, 30 Oct 2021 14:29:00 +0000
Message-ID: <142631.c955242661@nixpkgs.nixlore.dev>
In-Reply-To: <142631@nixpkgs.nixlore.dev>
References: <142631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142631#issuecomment-955242661
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-instantiate --eval --strict --show-trace ./maintainers/scripts/eval-release.nix`

```
error: evaluation aborted with the following error message: 'cannot find attribute `qt5.qtlottie''
...
...
… while evaluating the attribute 'x86_64-darwin'

       … while evaluating the attribute 'qtlottie'

       … while evaluating the attribute 'qt5'
```
