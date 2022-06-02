From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tflint: 0.36.2 -> 0.37.0
Date: Thu, 02 Jun 2022 09:47:19 +0000
Message-ID: <175888.r993287448@nixpkgs.nixlore.dev>
In-Reply-To: <175888@nixpkgs.nixlore.dev>
References: <175888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175888#pullrequestreview-993287448
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/175888#issuecomment-1144664287)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-175888]$ ./results/tflint/bin/tflint -h
Usage:
  tflint [OPTIONS] [FILE or DIR...]

Application Options:
  -v, --version                                                 Print TFLint version
[...]
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
