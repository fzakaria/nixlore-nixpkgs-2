From: "lobre" <lobre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging request: tailwindcss cli
Date: Tue, 14 Dec 2021 09:23:03 +0000
Message-ID: <149333.c993338928@nixpkgs.nixlore.dev>
In-Reply-To: <149333@nixpkgs.nixlore.dev>
References: <149333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/149333#issuecomment-993338928
X-GitHub-Login: lobre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I confirm. From what I see, the package is included in the `nixpkgs-unstable` branch.
```
commit af0da8e2eaf7ccafba00fc778fe87ad3d7faf492
Author: Joel <joel@joel.tokyo>
Date:   Fri Dec 10 11:37:25 2021 +1000

    tailwindcss: init at 3.0.1
```
```
$ git branch --all --contains af0da8e2eaf7ccafba00fc778fe87ad3d7faf492

remotes/origin/haskell-updates
remotes/origin/master
remotes/origin/nixos-unstable
remotes/origin/nixos-unstable-small
remotes/origin/nixpkgs-unstable        <-- HERE
remotes/origin/staging
remotes/origin/staging-next
```
And the last successful build of `nixpkgs-unstable` (as reported on https://status.nixos.org/) is `c473cc8714710179df205b153f4e9fa007107ff9`.

And so `af0da8e2eaf7ccafba00fc778fe87ad3d7faf492` belongs to this build.
```
$ git log --oneline c473cc8714710179df205b153f4e9fa007107ff9 | grep af0da8e2eaf
af0da8e2eaf tailwindcss: init at 3.0.1
```
However, I still don’t see it in https://search.nixos.org
