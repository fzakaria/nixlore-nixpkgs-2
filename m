From: "MarekPasnikowski" <MarekPasnikowski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Akonadi Does Not Work
Date: Tue, 15 Feb 2022 23:21:13 +0000
Message-ID: <160145.c1040896937@nixpkgs.nixlore.dev>
In-Reply-To: <160145@nixpkgs.nixlore.dev>
References: <160145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160145#issuecomment-1040896937
X-GitHub-Login: MarekPasnikowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ ps -f -p $(ps -o ppid= -p 3370)
UID          PID    PPID  C STIME TTY          TIME CMD
marek       1638       1  0 lut15 ?        00:00:00 /nix/store/24ljibki63lxk0m11qnw8fh9smh64g3x-systemd-249.7/lib/systemd/systemd --user
```
