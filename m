From: "DolceTriade" <DolceTriade@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bazel doesn't include diff
Date: Fri, 18 Aug 2023 09:25:00 +0000
Message-ID: <249846.c1683626241@nixpkgs.nixlore.dev>
In-Reply-To: <249846@nixpkgs.nixlore.dev>
References: <249846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249846#issuecomment-1683626241
X-GitHub-Login: DolceTriade
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noted https://github.com/bazelbuild/buildtools/blob/1ccdfb63abbc0b7d51effa67a9b766d0d1c5b4cb/differ/diff.go#L31, for `buildifier_test` and various analyzers if you want to include them for use with nogo (For example, you can use the [nogo-analyzer](https://github.com/sluongng/nogo-analyzer) repo for nogo analyzers, which implements the [gofmt](https://github.com/sluongng/nogo-analyzer/blob/master/goci-lint/gofmt/analyzer.go) analyzer, which uses [diff](https://github.com/golangci/gofmt/blob/master/gofmt/internal/diff/diff.go#L19) as a subprocess under the hood as well).
