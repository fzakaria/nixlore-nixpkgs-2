From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] FIX: agdaPackages.cubical
Date: Fri, 23 Jul 2021 19:28:33 +0000
Message-ID: <131149.c885867618@nixpkgs.nixlore.dev>
In-Reply-To: <131149@nixpkgs.nixlore.dev>
References: <131149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131149#issuecomment-885867618
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
reword 30a0c213eb4 added newer version of cubical Agda
fixup 6bc702b4fa9 added patch to cubical agda
fixup a2f61df7776 agdaPackages.cubical: 0.2 -> unstable
fixup 82034c77c7f agdaPackages.cubical: 0.2 -> unstable
drop cb1e38b389e deleted tested package
drop 548aedd729f returned all-packages.nix
```
in the next dialog
```
agdaPackages.cubical: 0.2 -> unstable
```

it would have been like this but this pr seems to be not needed now https://github.com/NixOS/nixpkgs/pull/131226

Thank you for the pr though!
if you'd like to commit the other changes then feel free to open a another pr 

you should do your work in a separate branch instead of master
if you'd like to update your fork run
```
# if not done before 
# git remote add upstream https://github.com/NixOS/nixpkgs.git

git fetch upstream
git checkout master
git rebase upstream/master
git push
```
