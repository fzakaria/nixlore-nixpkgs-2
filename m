From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nim-unwrapped: add darwin.Security build input
Date: Sat, 25 Mar 2023 08:14:19 +0000
Message-ID: <222243.c1483760834@nixpkgs.nixlore.dev>
In-Reply-To: <222243@nixpkgs.nixlore.dev>
References: <222243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222243#issuecomment-1483760834
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still fails as:
```
       > ld: framework not found Security
       > clang-11: error: linker command failed with exit code 1 (use -v to see invocation)
```
