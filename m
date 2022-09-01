From: "NelsonJeppesen" <NelsonJeppesen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glooctl: 1.12.10 -> 1.12.11
Date: Thu, 01 Sep 2022 15:34:42 +0000
Message-ID: <189257.r1093627218@nixpkgs.nixlore.dev>
In-Reply-To: <189257@nixpkgs.nixlore.dev>
References: <189257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189257#pullrequestreview-1093627218
X-GitHub-Login: NelsonJeppesen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

:+1: 

```
nixpkgs on  auto-update/glooctl [$]
❯ nixpkgs-review pr 189257
```

```
[nix-shell:~/.cache/nixpkgs-review/pr-189257]$ glooctl version;glooctl  check
----------
glooctl binary version (1.12.11) differs from server components (v1.11.6) by at least a minor version.
Consider running:
glooctl upgrade --release=v1.11.6
.....

Checking deployments... OK
Checking pods... OK
Checking upstreams...
...
```

Reviewed-by: NelsonJeppesen <NelsonJeppesen@users.noreply.github.com>
