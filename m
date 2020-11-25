From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd.tmpfiles: add structured attrs
Date: Wed, 25 Nov 2020 13:29:02 +0000
Message-ID: <97702.c733706624@nixpkgs.nixlore.dev>
In-Reply-To: <97702@nixpkgs.nixlore.dev>
References: <97702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97702#issuecomment-733706624
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
~/nixpkgs (master)> git rev-parse HEAD
15a07be25037d7d13ad561fd4b0339850c4d120b

~/nixpkgs (master)> nix-build nixos/tests/mpd.nix
...
client: must fail: /nix/store/gyn0mq4f13bk31labqss7w0j9malfm3s-mpc-0.33/bin/mpc --wait -h serverPulseAudio status
serverPulseAudio # [   12.650466] refused connection: IN=eth1 OUT= MAC=52:54:00:12:01:03:52:54:00:12:01:01:08:00 SRC=192.168.1.1 DST=192.168.1.3 LEN=60 TOS=0x00 PREC=0x00 TTL=64 ID=63023 DF PROTO=TCP SPT=46206 DPT=6600 WINDOW=64240 RES=0x00 SYN URGP=0
serverPulseAudio # [   13.659952] refused connection: IN=eth1 OUT= MAC=52:54:00:12:01:03:52:54:00:12:01:01:08:00 SRC=192.168.1.1 DST=192.168.1.3 LEN=60 TOS=0x00 PREC=0x00 TTL=64 ID=63024 DF PROTO=TCP SPT=46206 DPT=6600 WINDOW=64240 RES=0x00 SYN URGP=0
serverPulseAudio # [   15.708050] refused connection: IN=eth1 OUT= MAC=52:54:00:12:01:03:52:54:00:12:01:01:08:00 SRC=192.168.1.1 DST=192.168.1.3 LEN=60 TOS=0x00 PREC=0x00 TTL=64 ID=63025 DF PROTO=TCP SPT=46206 DPT=6600 WINDOW=64240 RES=0x00 SYN URGP=0
serverALSA # [   24.272787] nscd[837]: 837 checking for monitored file `/etc/netgroup': No such file or directory
serverPulseAudio # [   19.740156] refused connection: IN=eth1 OUT= MAC=52:54:00:12:01:03:52:54:00:12:01:01:08:00 SRC=192.168.1.1 DST=192.168.1.3 LEN=60 TOS=0x00 PREC=0x00 TTL=64 ID=63026 DF PROTO=TCP SPT=46206 DPT=6600 WINDOW=64240 RES=0x00 SYN URGP=0
serverPulseAudio # [   24.342456] nscd[829]: 829 checking for monitored file `/etc/netgroup': No such file or directory
serverPulseAudio # [   28.124514] refused connection: IN=eth1 OUT= MAC=52:54:00:12:01:03:52:54:00:12:01:01:08:00 SRC=192.168.1.1 DST=192.168.1.3 LEN=60 TOS=0x00 PREC=0x00 TTL=64 ID=63027 DF PROTO=TCP SPT=46206 DPT=6600 WINDOW=64240 RES=0x00 SYN URGP=0
client # [   24.376075] nscd[809]: 809 checking for monitored file `/etc/netgroup': No such file or directory
client # MPD error: Timeout while connecting
(30.01 seconds)
(48.98 seconds)
test script finished in 49.01s
cleaning up
killing client (pid 49)
killing serverALSA (pid 9)
killing serverPulseAudio (pid 29)
(0.00 seconds)
/nix/store/0hih2zc6ham7rd1f11rmspgz50yir301-vm-test-run-mpd
```

:man_shrugging:
