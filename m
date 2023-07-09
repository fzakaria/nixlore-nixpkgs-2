From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] VictoriaMetrics: 1.91.0 -> 1.91.3
Date: Sun, 09 Jul 2023 08:32:04 +0000
Message-ID: <242354.r1520866842@nixpkgs.nixlore.dev>
In-Reply-To: <242354@nixpkgs.nixlore.dev>
References: <242354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242354#pullrequestreview-1520866842
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM. I was able to build it on aarch64-darwin too.

Would you mind also adding the following line to the derivation?
```
__darwinAllowLocalNetworking = true;
```
I discovered that the tests require binding to localhost, and this is needed to build the package on macOS with sandboxing enabled.

Reviewed-by: tjni <tjni@users.noreply.github.com>
