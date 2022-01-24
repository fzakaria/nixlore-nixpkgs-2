From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] checkip: 0.16.2 -> 0.17.3
Date: Mon, 24 Jan 2022 07:22:40 +0000
Message-ID: <156393.r860553837@nixpkgs.nixlore.dev>
In-Reply-To: <156393@nixpkgs.nixlore.dev>
References: <156393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156393#pullrequestreview-860553837
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/156393#issuecomment-1019792341)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-156393]$ ./results/checkip/bin/checkip 3.67.234.155
dns name       --> ec2-3-67-234-155.eu-central-1.compute.amazonaws.com
iptoasn.com    --> AS description: AMAZON-02 - Amazon.com, Inc.
ping           --> 0% packet loss, sent 5, recv 5, avg round-trip 6 ms
Malicious      --> 0% ✅
[...]
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
