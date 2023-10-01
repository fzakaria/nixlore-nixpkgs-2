From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] update duckdb to 0.9.0
Date: Sun, 01 Oct 2023 00:38:49 +0000
Message-ID: <258203.c1741896315@nixpkgs.nixlore.dev>
In-Reply-To: <258203@nixpkgs.nixlore.dev>
References: <258203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258203#issuecomment-1741896315
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ### duckdb
> 
>     * use `deepClone = true;` so the build can get the git hash so the version is properly reported. `leaveDotGit = true;` and a patch almost works but the hash returned from `git log -1 --format=%h` is a few characters to short.

i can change this to use `--format=%H` to get the full hash and then with a minor patch `leaveDotGit = true;` will work if `deepClone` is undesirable.
