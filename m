From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aliyun-cli: 3.0.123 -> 3.0.124
Date: Mon, 15 Aug 2022 10:44:43 +0000
Message-ID: <186758.c1214876886@nixpkgs.nixlore.dev>
In-Reply-To: <186758@nixpkgs.nixlore.dev>
References: <186758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186758#issuecomment-1214876886
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm behind on those, because they're scheduled to build in batches. Maybe I can automate it at some point.
For this one:
```
go: github.com/alibabacloud-go/tea@v1.1.19: Get "https://proxy.golang.org/github.com/alibabacloud-go/tea/@v/v1.1.19.mod": x509: OSStatus -26276
```
Which is weird, because the browser can reach it just fine. Something's weird with the download system...
