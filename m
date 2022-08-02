From: "NelsonJeppesen" <NelsonJeppesen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glooctl: 1.11.25 -> 1.12.0
Date: Tue, 02 Aug 2022 20:18:17 +0000
Message-ID: <184849.r1059376967@nixpkgs.nixlore.dev>
In-Reply-To: <184849@nixpkgs.nixlore.dev>
References: <184849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184849#pullrequestreview-1059376967
X-GitHub-Login: NelsonJeppesen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```system
$ nixpkgs-review pr 184849
...
Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/184849

1 package built:
glooctl

$ /nix/store/ddfhjajcg6b4pach8hf4nv63kxiyhrxl-nix-2.10.3/bin/nix-shell /home/nelson/.cache/nixpkgs-review/pr-184849/shell.nix

[nix-shell:~/.cache/nixpkgs-review/pr-184849]$ glooctl version
Client: {"version":"1.12.0"}
Server: version undefined, could not find any version of gloo running
[nix-shell:~/.cache/nixpkgs-review/pr-184849]$ glooctl check -x secrets
----------

Checking deployments... OK
Checking pods... OK
Checking upstreams... OK
Checking upstream groups... OK
Checking auth configs... OK
Checking rate limit configs... OK
Checking VirtualHostOptions... OK
Checking RouteOptions... OK
Checking virtual services... OK
Checking gateways... OK
Checking proxies... OK
No problems detected.
Skipping Gloo Instance check -- Gloo Federation not detected

[nix-shell:~/.cache/nixpkgs-review/pr-184849]$
```

Looks good mr bot :+1:

Reviewed-by: NelsonJeppesen <NelsonJeppesen@users.noreply.github.com>
