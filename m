From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-chromecast: 0.2.8 -> 0.2.9
Date: Thu, 11 Feb 2021 17:32:37 +0000
Message-ID: <112793.r588812798@nixpkgs.nixlore.dev>
In-Reply-To: <112793@nixpkgs.nixlore.dev>
References: <112793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112793#pullrequestreview-588812798
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package build (see https://github.com/NixOS/nixpkgs/pull/112793#issuecomment-777649727)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-112793]$ ./results/go-chromecast/bin/go-chromecast --version
go-chromecast v0.2.9 (v0.2.9) unknown
...ew/pr-112793]$ ./results/go-chromecast/bin/go-chromecast --addr 192.168.1.86 status
Idle, volume=0.40 muted=false
```

Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
