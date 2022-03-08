From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arping: 2.22 -> 2.23
Date: Tue, 08 Mar 2022 10:04:58 +0000
Message-ID: <163239.r902801288@nixpkgs.nixlore.dev>
In-Reply-To: <163239@nixpkgs.nixlore.dev>
References: <163239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163239#pullrequestreview-902801288
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/163239#issuecomment-1061604765)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-163239]$ sudo ./results/arping/bin/arping 192.168.2.1
arping: lookup dev: No matching interface found using getifaddrs().
arping: Unable to automatically find interface to use. Is it on the local LAN?
arping: Use -i to manually specify interface. Guessing interface ens3.
ARPING 192.168.2.1
[...]
^C
--- 192.168.2.1 statistics ---
6 packets transmitted, 0 packets received, 100% unanswered (0 extra)
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
