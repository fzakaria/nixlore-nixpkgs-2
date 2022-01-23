From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kube-hunter: 0.6.3 -> 0.6.4
Date: Sun, 23 Jan 2022 20:19:00 +0000
Message-ID: <156336.r860367269@nixpkgs.nixlore.dev>
In-Reply-To: <156336@nixpkgs.nixlore.dev>
References: <156336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156336#pullrequestreview-860367269
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/156336#issuecomment-1019558326)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-156336]$ ./results/kube-hunter/bin/kube-hunter 
Choose one of the options below:
1. Remote scanning      (scans one or more specific IPs or DNS names)
2. Interface scanning   (scans subnets on all local network interfaces)
3. IP range scanning    (scans a given IP range)
Your choice: 

[...]
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
