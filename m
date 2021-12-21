From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stress-ng: 0.13.08 -> 0.13.09
Date: Tue, 21 Dec 2021 19:24:30 +0000
Message-ID: <151623.c999035141@nixpkgs.nixlore.dev>
In-Reply-To: <151623@nixpkgs.nixlore.dev>
References: <151623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151623#issuecomment-999035141
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ stress-ng --version
stress-ng, version 0.13.09 (gcc 10.3, x86_64 Linux 5.10.81) 💻🔥

$ stress-ng --cpu 4 --vm 2 --hdd 1 --fork 8 --timeout 2m --metrics
stress-ng: info:  [34665] setting to a 120 second (2 mins, 0.00 secs) run per stressor
stress-ng: info:  [34665] dispatching hogs: 4 cpu, 2 vm, 1 hdd, 8 fork
stress-ng: info:  [34665] successful run completed in 120.20s (2 mins, 0.20 secs)
stress-ng: info:  [34665] stressor       bogo ops real time  usr time  sys time   bogo ops/s     bogo ops/s CPU used per
stress-ng: info:  [34665]                           (secs)    (secs)    (secs)   (real time) (usr+sys time) instance (%)
stress-ng: info:  [34665] cpu              246244    120.00    233.86     12.14      2052.01        1000.99        51.25
stress-ng: info:  [34665] vm              2245808    120.01    112.15      9.04     18713.82       18531.30        50.49
stress-ng: info:  [34665] hdd             1048576    120.20     24.76     27.10      8723.50       20219.36        43.14
stress-ng: info:  [34665] fork             130822    120.00     19.46     22.75      1090.18        3099.31         4.40

```
