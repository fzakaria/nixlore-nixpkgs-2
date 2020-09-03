From: "bkchr" <bkchr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: Get rid of `cc.gcc`
Date: Thu, 03 Sep 2020 19:15:50 +0000
Message-ID: <91293.c686704568@nixpkgs.nixlore.dev>
In-Reply-To: <91293@nixpkgs.nixlore.dev>
References: <91293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91293#issuecomment-686704568
X-GitHub-Login: bkchr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 Hey, I think this broke the "aarch64-android-prebuilt" pkgs.

Just try with: 
```
nix-build -p pkgsCross.aarch64-android-prebuilt.hello
```
