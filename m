From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] testssl: 3.0.4 -> 3.0.5
Date: Fri, 18 Jun 2021 12:43:40 +0000
Message-ID: <127336.r687365652@nixpkgs.nixlore.dev>
In-Reply-To: <127336@nixpkgs.nixlore.dev>
References: <127336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127336#pullrequestreview-687365652
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/127336#issuecomment-864009805)
- [ ] all depending packages build
- [x] tested on x86_64
```bash
...ew/pr-127336]$ ./results/testssl/bin/testssl.sh -W nixos.org
[...]
 SWEET32 (CVE-2016-2183, CVE-2016-6329)    not vulnerable (OK)

 Done 2021-06-18 14:43:00 [  12s] -->> 159.65.118.56:443 (nixos.org) <<--

--------------------------------------------------------------------
Done testing now all IP addresses (on port 443): 161.35.218.92 159.65.118.56
[...]
```
Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
