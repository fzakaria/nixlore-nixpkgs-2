From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sniffglue: 0.11.1 -> 0.12.0
Date: Wed, 24 Mar 2021 22:21:32 +0000
Message-ID: <117521.r620278832@nixpkgs.nixlore.dev>
In-Reply-To: <117521@nixpkgs.nixlore.dev>
References: <117521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117521#pullrequestreview-620278832
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/117521#issuecomment-806221887)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-117521]$ sudo ./results/sniffglue/bin/sniffglue 
Listening on device: "enp1s0", verbosity 0/4
[2021-03-24T22:20:51Z WARN  sniffglue::sandbox] couldn't find config
[2021-03-24T22:20:51Z WARN  sniffglue::sandbox] executing as root!
^C
```

Update looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
