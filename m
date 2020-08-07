From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cmake.setupHook: define shareDocName
Date: Fri, 07 Aug 2020 15:55:27 +0000
Message-ID: <93166.c670585962@nixpkgs.nixlore.dev>
In-Reply-To: <93166@nixpkgs.nixlore.dev>
References: <93166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93166#issuecomment-670585962
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I saw the error `grep: Invalid range end` in a CMake-based derivation. It seems to stem from this PR:

```
$ grep -q '[^a-zA-Z0-9_-+]'
grep: Invalid range end
```
