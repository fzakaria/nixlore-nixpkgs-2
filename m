From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib: add callLocklessFlake
Date: Sat, 09 Apr 2022 15:42:02 +0000
Message-ID: <167947.r937151378@nixpkgs.nixlore.dev>
In-Reply-To: <167947@nixpkgs.nixlore.dev>
References: <167947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167947#pullrequestreview-937151378
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems useful.

Some thoughts in the file comments +

- please move this to a new `lib/flakes.nix` file. Trivial is the worst name. Might as well call it utils ;)
- add one or two tests in `lib/tests`
- format the new file with `nixpkgs-fmt`
