From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-kernel: Enable BTF
Date: Wed, 29 Sep 2021 13:56:34 +0000
Message-ID: <127922.c930201643@nixpkgs.nixlore.dev>
In-Reply-To: <127922@nixpkgs.nixlore.dev>
References: <127922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127922#issuecomment-930201643
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Kernel without btf: 

```
$ wc -c bzImage
6360032
```

Kernel with btf
```
$ wc -c ./result/bzImage
7280640 ./result/bzImage
```

So it's a 14% increase for the kernel image.

Not sure where the 10x increase for zfs comes from.
