From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sniffglue: 0.13.0 -> 0.13.1
Date: Wed, 15 Sep 2021 19:28:41 +0000
Message-ID: <137923.r755540455@nixpkgs.nixlore.dev>
In-Reply-To: <137923@nixpkgs.nixlore.dev>
References: <137923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137923#pullrequestreview-755540455
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/137923#issuecomment-920314630)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-137923]$ sudo ./results/sniffglue/bin/sniffglue 
Listening on device: "ens3", verbosity 0/4
[2021-09-15T19:27:17Z WARN  sniffglue::sandbox] couldn't find config
[2021-09-15T19:27:17Z WARN  sniffglue::sandbox] executing as root!
^C
[...]
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
