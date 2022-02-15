From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opentelemetry-collector-contrib: 0.43.0 -> 0.44.0
Date: Tue, 15 Feb 2022 09:51:19 +0000
Message-ID: <159653.r882727327@nixpkgs.nixlore.dev>
In-Reply-To: <159653@nixpkgs.nixlore.dev>
References: <159653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159653#pullrequestreview-882727327
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```
./results/opentelemetry-collector-contrib/bin/otelcontribcol -v
2022/02/15 09:25:59 proto: duplicate proto type registered: jaeger.api_v2.PostSpansRequest
2022/02/15 09:25:59 proto: duplicate proto type registered: jaeger.api_v2.PostSpansResponse
otelcontribcol version v0.44.0
```

Weird warnings in `--version` but it also exists upstream. I've opened an issue: https://github.com/open-telemetry/opentelemetry-collector-contrib/issues/7931

LGTM

Reviewed-by: 06kellyjac <06kellyjac@users.noreply.github.com>
