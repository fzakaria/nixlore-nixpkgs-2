From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tfsec: 0.39.14 -> 0.39.16
Date: Mon, 05 Apr 2021 08:36:05 +0000
Message-ID: <118560.r627710430@nixpkgs.nixlore.dev>
In-Reply-To: <118560@nixpkgs.nixlore.dev>
References: <118560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118560#pullrequestreview-627710430
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/118560#issuecomment-813275045)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-118560]$ ./results/tfsec/bin/tfsec -h
tfsec is a simple tool to detect potential security vulnerabilities in your terraformed infrastructure.

Usage:
  tfsec [directory] [flags]

Flags:
      --concise-output               Reduce the amount of output and no statistics
      --config-file string           Config file to use during run
[...]
...ew/pr-118560]$ ./results/tfsec/bin/tfsec -v
0.39.16
[...]
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
