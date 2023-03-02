From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ali: init at 0.7.5
Date: Thu, 02 Mar 2023 07:56:21 +0000
Message-ID: <218652.r1321201555@nixpkgs.nixlore.dev>
In-Reply-To: <218652@nixpkgs.nixlore.dev>
References: <218652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218652#pullrequestreview-1321201555
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package path fits guidelines
- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] `meta.description` is set and fits guidelines
- [x] `meta.license` fits upstream license
- [x] `meta.maintainers` is set
- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/217684#issuecomment-1445909788)
- [ ] all depending packages build
- [x] tested on x86_64
```bash
...ew/pr-218652]$ ./results/ali/bin/ali -h
Usage:
  ali [flags] <target URL>

Flags:
  -b, --body string                A request body to be sent.
[...]
```
Looks good to me.

The position of the entry for `all-packages.nix` could be better but it's hard to find good arguments at the moment aka the current state of the file.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
