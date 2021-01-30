From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpd: 0.22.3 -> 0.22.4
Date: Sat, 30 Jan 2021 16:57:50 +0000
Message-ID: <111324.r579783223@nixpkgs.nixlore.dev>
In-Reply-To: <111324@nixpkgs.nixlore.dev>
References: <111324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111324#pullrequestreview-579783223
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package build (see https://github.com/NixOS/nixpkgs/pull/111324#issuecomment-770243573)
- [ ] all depending packages build
- [x] executables tested on x86_64
```bash
...w/pr-111324]$ ./results/mpd/bin/mpd --version
Music Player Daemon 0.22.4 (0.22.4)
Copyright 2003-2007 Warren Dukes <warren.dukes@gmail.com>
Copyright 2008-2018 Max Kellermann <max.kellermann@gmail.com>
This is free software; see the source for copying conditions.  There is NO
warranty; not even MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.

Database plugins:
 simple proxy
[...]
```
Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
