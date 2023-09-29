From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NVMe Issues on recent kernels.
Date: Fri, 29 Sep 2023 08:03:18 +0000
Message-ID: <257159.c1740477056@nixpkgs.nixlore.dev>
In-Reply-To: <257159@nixpkgs.nixlore.dev>
References: <257159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/257159#issuecomment-1740477056
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's annoying to capture but finally managed to get more info

```
I/O Cmd(0x2) @ LBA [..] I/O Error (sct 0x3 / sc 0x71)
I/O error, dev nvme0n1, op 0x0:(READ) flags 0x8070phys_seg 13 prio class 2
nvme nvme0: Disabling device after reset failure: -19
```

![image](https://github.com/NixOS/nixpkgs/assets/303897/a64db929-e69e-47d5-ae63-21ca0fcd93e3)
![image](https://github.com/NixOS/nixpkgs/assets/303897/5d023157-1b5c-4cde-b4c6-d750ace02a64)
