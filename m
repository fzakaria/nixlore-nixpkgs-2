From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] termshark: 2.1.1 -> 2.2.0
Date: Sat, 06 Feb 2021 21:46:44 +0000
Message-ID: <112215.r584921707@nixpkgs.nixlore.dev>
In-Reply-To: <112215@nixpkgs.nixlore.dev>
References: <112215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112215#pullrequestreview-584921707
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package build (see https://github.com/NixOS/nixpkgs/pull/112215#issuecomment-774548313)
- [ ] all depending packages build
- [x] library tested on x86_64

```bash
...ew/pr-112215]$ sudo ./results/termshark/bin/termshark --version
termshark v2.2.0
...ew/pr-112215]$ sudo ./results/termshark/bin/termshark
(The termshark UI will start when packets are detected...)
Packets read from enp1s0 have been saved in /root/.cache/termshark/pcaps/enp1s0--2021-02-06--22-45-14.pcap
```

Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
