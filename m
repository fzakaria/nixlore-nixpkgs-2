From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] globalping-cli: init at 1.1.0
Date: Sun, 06 Aug 2023 02:47:57 +0000
Message-ID: <246208.r1564050474@nixpkgs.nixlore.dev>
In-Reply-To: <246208@nixpkgs.nixlore.dev>
References: <246208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246208#pullrequestreview-1564050474
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Code looks good

Builds, works

```
[nix-shell:~/.cache/nixpkgs-review/pr-246208]$ globalping ping jsdelivr.com from Germany --limit 2
> EU, DE, Frankfurt, ASN:31898, Oracle Corporation
PING jsdelivr.com (104.21.23.24) 56(84) bytes of data.
64 bytes from 104.21.23.24 (104.21.23.24): icmp_seq=1 ttl=61 time=0.710 ms
64 bytes from 104.21.23.24 (104.21.23.24): icmp_seq=2 ttl=61 time=0.681 ms
64 bytes from 104.21.23.24 (104.21.23.24): icmp_seq=3 ttl=61 time=0.687 ms

--- jsdelivr.com ping statistics ---
3 packets transmitted, 3 received, 0% packet loss, time 401ms
rtt min/avg/max/mdev = 0.681/0.692/0.710/0.012 ms

> EU, DE, Falkenstein, ASN:24940, Hetzner Online GmbH
PING  (172.67.208.113) 56(84) bytes of data.
64 bytes from 172.67.208.113 (172.67.208.113): icmp_seq=1 ttl=55 time=5.49 ms
64 bytes from 172.67.208.113 (172.67.208.113): icmp_seq=2 ttl=55 time=5.33 ms
64 bytes from 172.67.208.113 (172.67.208.113): icmp_seq=3 ttl=55 time=5.34 ms

---  ping statistics ---
3 packets transmitted, 3 received, 0% packet loss, time 402ms
rtt min/avg/max/mdev = 5.328/5.386/5.494/0.076 ms
```

Thanks for your contribution! :sparkles:

Reviewed-by: davidak <davidak@users.noreply.github.com>
