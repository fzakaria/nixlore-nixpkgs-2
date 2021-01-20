From: "Coda-Coda" <Coda-Coda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jabref: 5.1 -> 5.2
Date: Wed, 20 Jan 2021 02:38:42 +0000
Message-ID: <109870.c763287877@nixpkgs.nixlore.dev>
In-Reply-To: <109870@nixpkgs.nixlore.dev>
References: <109870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109870#issuecomment-763287877
X-GitHub-Login: Coda-Coda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't work for me, when I use 5.2 I get the following error on running `jabref`
I am using NixOS 20.09

```bash
[...@nixos:~]$ jabref 
#
# A fatal error has been detected by the Java Runtime Environment:
#
#  SIGSEGV (0xb) at pc=0x0000000000000000, pid=20993, tid=20994
#
# JRE version:  (15.0.1+9) (build )
# Java VM: OpenJDK 64-Bit Server VM (15.0.1+9, mixed mode, tiered, compressed oops, g1 gc, linux-amd64)
# Problematic frame:
# C  0x0000000000000000
#
# Core dump will be written. Default location: Core dumps may be processed with "/nix/store/lqv1qn0r19kzc9hhibj8k667049196wr-systemd-246.6/lib/systemd/systemd-coredump %P %u %g %s %t %c %h" (or dumping to /home/.../core.20993)
#
# An error report file with more information is saved as:
# /home/.../hs_err_pid20993.log
#
#
Aborted (core dumped)
```
