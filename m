From: "NelsonJeppesen" <NelsonJeppesen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glooctl: 1.12.9 -> 1.12.10
Date: Tue, 30 Aug 2022 02:30:19 +0000
Message-ID: <188856.r1089554165@nixpkgs.nixlore.dev>
In-Reply-To: <188856@nixpkgs.nixlore.dev>
References: <188856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188856#pullrequestreview-1089554165
X-GitHub-Login: NelsonJeppesen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

tested good
```
❯ nixpkgs-review pr 188856
...
```
```
[nix-shell:~/.cache/nixpkgs-review/pr-188856]$ glooctl check
Checking deployments... Gloo is not installed
Checking pods... OK
Checking upstreams... OK
Checking upstream groups... OK
Checking auth configs... OK
Checking rate limit configs... OK
Checking VirtualHostOptions... OK
Checking RouteOptions... OK
...
```

Reviewed-by: NelsonJeppesen <NelsonJeppesen@users.noreply.github.com>
