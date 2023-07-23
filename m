From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: go-modules -> goModules
Date: Sun, 23 Jul 2023 16:06:21 +0000
Message-ID: <242905.c1646877937@nixpkgs.nixlore.dev>
In-Reply-To: <242905@nixpkgs.nixlore.dev>
References: <242905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242905#issuecomment-1646877937
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get a failure on master too

```
nix build ".#k2tf.go-modules" --rebuild
 ```
 
 so the issue is not related to this change, instead the issue has been there for maybe a long time and just hasn't shown because the go-modules is a FOD.
 
 The name change causes a rebuild but not a hash change
