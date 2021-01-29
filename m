From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitleaks: 7.2.0 -> 7.2.1
Date: Fri, 29 Jan 2021 08:04:12 +0000
Message-ID: <111100.r579017816@nixpkgs.nixlore.dev>
In-Reply-To: <111100@nixpkgs.nixlore.dev>
References: <111100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111100#pullrequestreview-579017816
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package build (see https://github.com/NixOS/nixpkgs/pull/111100#issuecomment-769646348)
- [ ] all depending packages build
- [x] executables tested on x86_64

```bash
...ew/pr-111100]$ ./results/gitleaks/bin/gitleaks -h
Usage:
  gitleaks [OPTIONS]

Application Options:
  -v, --verbose           Show verbose output from scan

[...]
```

Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
