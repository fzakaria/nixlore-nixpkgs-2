From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stgit: 0.23 -> 1.0
Date: Fri, 05 Mar 2021 14:43:57 +0000
Message-ID: <112533.c791462710@nixpkgs.nixlore.dev>
In-Reply-To: <112533@nixpkgs.nixlore.dev>
References: <112533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112533#issuecomment-791462710
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix build --no-link --keep-going --option build-use-sandbox relaxed -f /home/lass/.cache/nixpkgs-review/pr-112533/build.nix
warning: ignoring the user-specified setting 'sandbox', because it is a restricted setting and you are not a trusted user
hash mismatch in fixed-output derivation '/nix/store/95bx9yfw1f37klq6l8lc7xikg2jdw9qv-source':
  wanted: sha256:0nc388hi362rks9q60yvs2gbbf9v6qp031c0linv29wdqvavwva1
  got:    sha256:16q8994widg040n1ag4m82kbn3r02n39ah7dvwa7aixhw5y35vlm
cannot build derivation '/nix/store/l1w97phyb6vnv8jkhjivws4pl2dv1j7i-stgit-1.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/nfylkppaxwvdrcm25avxqhpby1dzmzdg-env.drv': 1 dependencies couldn't be built
```
