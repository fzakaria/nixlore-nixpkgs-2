From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libde265: 1.0.9 -> 1.0.10
Date: Sat, 28 Jan 2023 19:56:34 +0000
Message-ID: <213046.c1407474145@nixpkgs.nixlore.dev>
In-Reply-To: <213046@nixpkgs.nixlore.dev>
References: <213046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213046#issuecomment-1407474145
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`libheif` fails to build for me on macos 10.15:

```
clang-11: error: invalid argument '-compatibility_version 1.0.0' only allowed with '-dynamiclib'
```

(cherry-picked to master for testing)
