From: "leiserfg" <leiserfg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yuzu-ea: 3702 -> 3783, yuzu-mainline: 1475 -> 1513
Date: Mon, 31 Jul 2023 17:14:01 +0000
Message-ID: <243777.c1658804610@nixpkgs.nixlore.dev>
In-Reply-To: <243777@nixpkgs.nixlore.dev>
References: <243777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243777#issuecomment-1658804610
X-GitHub-Login: leiserfg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I mean:
```sh
  substituteInPlace    CMakeLists.txt \
    --replace "find_package(Vulkan 1.3.256 REQUIRED)" ""
```
