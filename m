From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdeApplications uses qt514 by default while all-packages.nix uses qt515, causing incompatibilites
Date: Thu, 29 Oct 2020 08:43:30 +0000
Message-ID: <100707.c718485260@nixpkgs.nixlore.dev>
In-Reply-To: <100707@nixpkgs.nixlore.dev>
References: <100707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100707#issuecomment-718485260
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aish, had a few typos.. Please try now:

```
# cd nixpkgs
git fetch doronbehar
git checkout doronbehar/pkg/kdeApplications/qt515
sudo nixos-rebuild switch -I nixpkgs=$PWD
```

If this doesn't work for you and you are on the *tracked* git branch `pkg/kdeApplications/qt515`, you should get the updated branch with `git pull -f`.
