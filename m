From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minizinc: enable gecode and cbc solvers by default
Date: Sat, 13 May 2023 11:39:12 +0000
Message-ID: <228752.c1546628940@nixpkgs.nixlore.dev>
In-Reply-To: <228752@nixpkgs.nixlore.dev>
References: <228752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228752#issuecomment-1546628940
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> but it should be installed automatically by the Gecode make install processes.

I cannot find `gecode.msc` anywhere in gecode:
  - I looked through the installed gecode artifacts in nix store and there's no msc files,
  - I looked through the gecode repo for "msc" and some strings that appear in the file, but no dice,
  - I did `./configure --prefix=... && make && make install` in the gecode repo and no msc file was installed.

@Dekker1 Do you happen to know what exactly is supposed to be generating `gecode.msc`?
