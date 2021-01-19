From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mindustry fails to start
Date: Tue, 19 Jan 2021 11:40:20 +0000
Message-ID: <109798.c762788085@nixpkgs.nixlore.dev>
In-Reply-To: <109798@nixpkgs.nixlore.dev>
References: <109798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109798#issuecomment-762788085
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@12Boti please try this:

```
rm -rf /tmp/arc ./*.so
nix-shell --pure -p mindustry --run mindustry -I nixpkgs=https://github.com/petabyteboy/nixpkgs/archive/feature/mindustry-fix.tar.gz
