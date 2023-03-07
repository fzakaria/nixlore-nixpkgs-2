From: "duijf" <duijf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] teleport: 12.0.2 -> 12.1.0
Date: Tue, 07 Mar 2023 14:13:55 +0000
Message-ID: <219971.r1328578015@nixpkgs.nixlore.dev>
In-Reply-To: <219971@nixpkgs.nixlore.dev>
References: <219971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219971#pullrequestreview-1328578015
X-GitHub-Login: duijf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Verified this with a local build on macOS (M1):

```
$ nix build .#teleport --json
[{"drvPath":"/nix/store/g0hn523vcwvbg9kcx10ikdgwsggbnxkj-teleport-12.1.0.drv","outputs":{"out":"/nix/store/rxdhn61qj26kb7x2df40jb0nsfh8v3nw-teleport-12.1.0"}}]
```

CC @arianvp

Reviewed-by: duijf <duijf@users.noreply.github.com>
