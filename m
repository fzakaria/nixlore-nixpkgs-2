From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: patch certificate CN verification
Date: Sun, 10 Apr 2022 07:06:20 +0000
Message-ID: <167993.r937215733@nixpkgs.nixlore.dev>
In-Reply-To: <167993@nixpkgs.nixlore.dev>
References: <167993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167993#pullrequestreview-937215733
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM.

I've tested `nix build 'github:NixOS/nixpkgs/pull/167993/head#python3Packages.pycurl'`.

Couldn't completely test
```bash
cd my/clone/of/nixpkgs
git switch nixos-unstable
git pull --ff-only
git cherry-pick 0fad2b34c4e1454ce83ec1486725771273c7c0dc
sudo nixos-rebuild --upgrade boot -I 'nixpkgs=.'
```
yet, as it would (as expected) re-build everything and the kitchen sink locally.

Reviewed-by: das-g <das-g@users.noreply.github.com>
