From: "eskytthe" <eskytthe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-redis-exporter: 1.44.0 -> 1.45.0
Date: Mon, 31 Oct 2022 20:37:27 +0000
Message-ID: <198376.r1162527455@nixpkgs.nixlore.dev>
In-Reply-To: <198376@nixpkgs.nixlore.dev>
References: <198376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198376#pullrequestreview-1162527455
X-GitHub-Login: eskytthe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Binær runs fine - tested with nixpkgs-review:
```
$ nix run nixpkgs#nixpkgs-review pr 198376
...
[nix-shell:~/.cache/nixpkgs-review/pr-198376]$ ./results/prometheus-redis-exporter/bin/redis_exporter 
INFO[0000] Redis Metrics Exporter 1.45.0    build date: unknown    sha1: unknown    Go: go1.19.2    GOOS: linux    GOARCH: amd64 
INFO[0000] Providing metrics at :9121/metrics
```

Reviewed-by: eskytthe <eskytthe@users.noreply.github.com>
