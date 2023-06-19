From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xivlauncher: 1.0.3 -> 1.0.4
Date: Mon, 19 Jun 2023 18:30:51 +0000
Message-ID: <238612.c1597599993@nixpkgs.nixlore.dev>
In-Reply-To: <238612@nixpkgs.nixlore.dev>
References: <238612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238612#issuecomment-1597599993
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 238612` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- xivlauncher

It builds and launches, but when I try to launch the game I get some logspam and no game:
```
wine: could not load ntdll.so: libunwind.so.8: cannot open shared object file: No such file or directory
```
Adding `libunwind` to buildInputs doesn't help...

I feel like I ran into something like this before but I don't remember any of the details.
