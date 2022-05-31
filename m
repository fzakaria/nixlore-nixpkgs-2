From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libbpf 0.7.0 -> 0.8.0, bpftrace: 0.14.1 -> 0.15.0
Date: Tue, 31 May 2022 19:56:12 +0000
Message-ID: <175467.c1142583982@nixpkgs.nixlore.dev>
In-Reply-To: <175467@nixpkgs.nixlore.dev>
References: <175467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175467#issuecomment-1142583982
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On the same machine also the new bpftrace works:

```
 sudo ./result/bin/bpftrace -e 'kprobe:schedule { printf("tgid: %d", ((struct task_struct*) curtask)->tgid); exit() }'
Attaching 1 probe...
tgid: 2653551
```
