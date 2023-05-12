From: "mxxntype" <mxxntype@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Users defined in users.users are unavailable on boot
Date: Fri, 12 May 2023 04:54:05 +0000
Message-ID: <231288.c1545130781@nixpkgs.nixlore.dev>
In-Reply-To: <231288@nixpkgs.nixlore.dev>
References: <231288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/231288#issuecomment-1545130781
X-GitHub-Login: mxxntype
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried `users.users.astrumaureus.uid = 1000`, that removed the
```console
reviving user 'astrumaureus' with UID 1000
```
line from the output of `nixos-rebuild switch`. `/etc/passwd` and `/etc/shadow` still contain no information about `astrumaureus` upon boot, though
