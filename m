From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: disable WERROR by default
Date: Tue, 31 May 2022 21:02:58 +0000
Message-ID: <175433.c1142637256@nixpkgs.nixlore.dev>
In-Reply-To: <175433@nixpkgs.nixlore.dev>
References: <175433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175433#issuecomment-1142637256
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, it was added in https://github.com/torvalds/linux/commit/3fe617ccafd6f5bb33c2391d6f4eeb41c1fd0151:

```
$ git tag --contains 3fe617ccafd6f5bb33c2391d6f4eeb41c1fd0151 | cat
v5.15
...
v5.15-rc7
...
v5.18
...
v5.18-rc7
```
