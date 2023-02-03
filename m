From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] qtcreator: 5.0.3 -> 9.0.1
Date: Fri, 03 Feb 2023 11:08:08 +0000
Message-ID: <189504.c1415719864@nixpkgs.nixlore.dev>
In-Reply-To: <189504@nixpkgs.nixlore.dev>
References: <189504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189504#issuecomment-1415719864
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the update from 8.0.1 to 9.0.1 is still only on your beta branch and not on this PR.

fixed (but i cant change the branch name, so its still qtcreator-8.0.1)

> HTTP Error 401: Unauthorized

sounds like github api rate-limiting

you can also just

```
cd nixpkgs
git fetch https://github.com/milahu/nixpkgs qtcreator-8.0.1:qtcreator-8.0.1 --depth 26
git checkout qtcreator-8.0.1
nix-build . -A qtcreator
./result/bin/qtcreator
```
