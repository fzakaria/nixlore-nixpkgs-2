From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: Get rid of `cc.gcc`
Date: Mon, 07 Sep 2020 05:47:22 +0000
Message-ID: <91293.c688050464@nixpkgs.nixlore.dev>
In-Reply-To: <91293@nixpkgs.nixlore.dev>
References: <91293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91293#issuecomment-688050464
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
NIX_PATH=./dir nix-shell -p pkgsCross.aarch64-android-prebuilt.hello
```

and

```
nix-build ./dir -A pkgsCross.aarch64-android-prebuilt.hello
```

should be equivalent.

@bkchr Could you include the logs / derivation it fails at? I bet it's having trouble with the Android toolchain?
