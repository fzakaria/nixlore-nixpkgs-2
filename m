From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitignore: add .envrc
Date: Thu, 03 Mar 2022 15:40:46 +0000
Message-ID: <162462.c1058169584@nixpkgs.nixlore.dev>
In-Reply-To: <162462@nixpkgs.nixlore.dev>
References: <162462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162462#issuecomment-1058169584
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mine looks like this:
```sh
export NIX_PATH=nixpkgs=$PWD/nixpkgs
export GITHUB_TOKEN=<redacted>
export GITHUB_AUTH=zimbatm:$GITHUB_TOKEN
```
(I also have a callPackage script that combines with NIX_PATH nicely)
