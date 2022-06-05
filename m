From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluent-bit: 1.8.11 -> 1.9.3
Date: Sun, 05 Jun 2022 02:32:02 +0000
Message-ID: <176301.r995968863@nixpkgs.nixlore.dev>
In-Reply-To: <176301@nixpkgs.nixlore.dev>
References: <176301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176301#pullrequestreview-995968863
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Can start up on x64 NixOS:

```
[nix-shell:~/.cache/nixpkgs-review/pr-176301]$ fluent-bit 
Fluent Bit v1.9.3
* Copyright (C) 2015-2022 The Fluent Bit Authors
* Fluent Bit is a CNCF sub-project under the umbrella of Fluentd
* https://fluentbit.io

[2022/06/05 10:31:10] [ info] [fluent bit] version=1.9.3, commit=, pid=3975794
[2022/06/05 10:31:10] [ info] [storage] version=1.2.0, type=memory-only, sync=normal, checksum=disabled, max_chunks_up=128
[2022/06/05 10:31:10] [ info] [cmetrics] version=0.3.1
[2022/06/05 10:31:10] [ info] [sp] stream processor started



^C[2022/06/05 10:31:32] [engine] caught signal (SIGINT)
[2022/06/05 10:31:32] [ warn] [engine] service will shutdown in max 5 seconds
[2022/06/05 10:31:33] [ info] [engine] service has stopped (0 pending tasks)

[nix-shell:~/.cache/nixpkgs-review/pr-176301]$ 
```

Reviewed-by: JohnAZoidberg <JohnAZoidberg@users.noreply.github.com>
