From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opentelemetry-collector: 0.31.0 -> 0.33.0
Date: Sun, 22 Aug 2021 12:02:12 +0000
Message-ID: <135243.c903258171@nixpkgs.nixlore.dev>
In-Reply-To: <135243@nixpkgs.nixlore.dev>
References: <135243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135243#issuecomment-903258171
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can't build it on darwin:
```
# github.com/open-telemetry/opentelemetry-collector-contrib/cmd/otelcontribcol
/nix/store/5psc6givws1ww94hbvr8411mb59nqqy4-go-1.16.7/share/go/pkg/tool/darwin_amd64/link: running clang failed: exit status 1
duplicate symbol '_readdrivestat' in:
    /private/tmp/nix-build-opentelemetry-collector-0.33.0.drv-0/go-link-390201380/000029.o
    /private/tmp/nix-build-opentelemetry-collector-0.33.0.drv-0/go-link-390201380/000032.o
ld: 1 duplicate symbol for architecture x86_64
clang-7: error: linker command failed with exit code 1 (use -v to see invocation)
builder for '/nix/store/34057slahhipnfp1y3qyji0512yyhz5i-opentelemetry-collector-0.33.0.drv' failed with exit code 1
error: build of '/nix/store/34057slahhipnfp1y3qyji0512yyhz5i-opentelemetry-collector-0.33.0.drv' failed
```

Will wait for ofborg: https://github.com/NixOS/nixpkgs/pull/135243/checks?check_run_id=3392948661
