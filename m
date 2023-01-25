From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-outdated: 0.11.1 -> 0.11.2
Date: Wed, 25 Jan 2023 04:25:15 +0000
Message-ID: <212362.c1403081295@nixpkgs.nixlore.dev>
In-Reply-To: <212362@nixpkgs.nixlore.dev>
References: <212362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212362#issuecomment-1403081295
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failing on x86_64-darwin:
```
       >   = note: Undefined symbols for architecture x86_64:
       >             "_CFURLSetResourcePropertyForKey", referenced from:
       >                 cargo_util::paths::exclude_from_backups::h777fd7f720235beb in cargo_outdated-34be6c6143d35919.cargo_outdated.c6cc1da9-cgu.15.rcgu.o
       >           ld: symbol(s) not found for architecture x86_64
       >           clang-11: error: linker command failed with exit code 1 (use -v to see invocation)
```
