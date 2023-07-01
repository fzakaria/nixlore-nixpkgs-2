From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zdns: 2022-03-14-unstable -> 2023-04-09-unstable
Date: Sat, 01 Jul 2023 10:35:35 +0000
Message-ID: <240879.r1508542434@nixpkgs.nixlore.dev>
In-Reply-To: <240879@nixpkgs.nixlore.dev>
References: <240879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240879#pullrequestreview-1508542434
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/240879#issuecomment-1615838965)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-240879]$ echo "nixos.org" | ./results/zdns/bin/zdns A
{"data":{"answers":[{"answer":"3.72.140.173","class":"IN","name":"nixos.org","ttl":20,"type":"A"},{"answer":"34.159.132.250","class":"IN","name":"nixos.org","ttl":20,"type":"A"}],"protocol":"udp","resolver":"192.168.1.1:53"},"name":"nixos.org","status":"NOERROR","timestamp":"2023-07-01T12:34:27+02:00"}
[...]
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
