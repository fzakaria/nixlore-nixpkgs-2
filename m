From: "sir4ur0n" <sir4ur0n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-maat: init at 1.0.3
Date: Sun, 03 Sep 2023 17:21:25 +0000
Message-ID: <208350.c1704357418@nixpkgs.nixlore.dev>
In-Reply-To: <208350@nixpkgs.nixlore.dev>
References: <208350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208350#issuecomment-1704357418
X-GitHub-Login: sir4ur0n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@drupol No, actually this JAR is a Java application, it is executable in itself.

So I just pushed a new version where it is also in `all-packages.nix`.

It seems to work e.g. by running on this branch:
```
$ nix-shell -I nixpkgs=./ -p code-maat
[]$ code-maat --help
This is Code Maat, a program used to collect statistics from a VCS.
[...]
```

I think it is mergeable now
