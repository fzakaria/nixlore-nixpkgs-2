From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Bring `ldid` to a top level package
Date: Wed, 18 May 2022 07:07:49 +0000
Message-ID: <173467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/173467
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

The `ldid` is an alternative to using `codesign` to sign apple darwin binaries. I can see that there's a PR that was merged in that brought `ldid` in to `pkgs.ios-cross-compile.ldid`, but `ldid` is also useful for apple executables like `vercel/pkg` bundled executables.

https://github.com/NixOS/nixpkgs/blob/451f200f676de18f7ecb54b1652d064c04a3c959/pkgs/development/compilers/ios-cross-compile/9.2.nix#L16-L21

There's not really an offical `ldid` implementation as there are many maintained forks:

* https://github.com/tpoechtrager/ldid - used by `pkgs.ios-cross-compile.ldid`
* https://github.com/xerub/ldid
* https://github.com/ProcursusTeam/ldid - seems the most active and the one used by ArchLinux (https://aur.archlinux.org/packages?O=0&SeB=nd&K=ldid&outdated=&SB=p&SO=d&PP=50&submit=Go)
* https://github.com/sbingner/ldid

So I think it's worth considering which one is the most active.

**Metadata**

* homepage URL: https://iphonedev.wiki/index.php/Ldid
* source URL: unknown
* license: AGPL-3.0 license
* platforms: linux

---
GitHub: https://github.com/NixOS/nixpkgs/issues/173467
