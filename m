From: "bkchr" <bkchr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: Get rid of `cc.gcc`
Date: Sun, 06 Sep 2020 19:06:04 +0000
Message-ID: <91293.c687872255@nixpkgs.nixlore.dev>
In-Reply-To: <91293@nixpkgs.nixlore.dev>
References: <91293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91293#issuecomment-687872255
X-GitHub-Login: bkchr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 

When I use without `-p` I get the following error:
```
nix-build pkgsCross.aarch64-android-prebuilt.hello 
error: getting status of '/home/bastian/projects/nixos/nixos-config/nixpkgs/pkgsCross.aarch64-android-prebuilt.hello': No such file or directory
```

But you can also use `nix-shell -p pkgsCross.aarch64-android-prebuilt.hello`, in the end it just needs to compile this package.
