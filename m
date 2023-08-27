From: "danielrolls" <danielrolls@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shellify: init at 0.10.0.3
Date: Sun, 27 Aug 2023 06:20:39 +0000
Message-ID: <251626.c1694583017@nixpkgs.nixlore.dev>
In-Reply-To: <251626@nixpkgs.nixlore.dev>
References: <251626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251626#issuecomment-1694583017
X-GitHub-Login: danielrolls
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks good. Thanks again @maralorn. I've learn a lot from this PR.
 
```
$ nix path-info .#shellify
evaluating derivation 'git+file:///home/dan/repos/nixpkgs-dr#shellify'/nix/store/zf9bmhyryc3s0h6y0cmkmdsslm5mxq77-shellify-0.10.0.3-bin
$ nix path-info .#haskellPackages.shellify
evaluating derivation 'git+file:///home/dan/repos/nixpkgs-dr#haskellPackages.shellify'/nix/store/zf9bmhyryc3s0h6y0cmkmdsslm5mxq77-shellify-0.10.0.3-bin
$ ls $(nix path-info .#shellify)
bin
```
