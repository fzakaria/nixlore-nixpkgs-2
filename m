From: "klemensn" <klemensn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bpftrace: Avoid manual page conflicts with bcc
Date: Thu, 26 May 2022 13:23:19 +0000
Message-ID: <174654.c1138573767@nixpkgs.nixlore.dev>
In-Reply-To: <174654@nixpkgs.nixlore.dev>
References: <174654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174654#issuecomment-1138573767
X-GitHub-Login: klemensn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've renamed the files now:
```
$ man -k any=biosnoop
biosnoop(8) - Trace block device I/O and print details incl. issuing PID.
biosnoop.bt(8) - Block I/O tracing tool, showing per I/O latency. Uses bpftrace/eBPF.
```
