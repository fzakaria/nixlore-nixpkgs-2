From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kerbrute: init at 0.0.2
Date: Sun, 19 Sep 2021 07:33:55 +0000
Message-ID: <138028.r758120019@nixpkgs.nixlore.dev>
In-Reply-To: <138028@nixpkgs.nixlore.dev>
References: <138028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138028#pullrequestreview-758120019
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
- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/138028#issuecomment-922429113)
- [ ] all depending packages build
- [x] tested on x86_64
```bash
...ew/pr-138028-2]$ ./results/kerbrute/bin/kerbrute -h
Impacket v0.9.23 - Copyright 2021 SecureAuth Corporation

usage: kerbrute [-h] [-debug] (-user USER | -users USERS) [-password PASSWORD | -passwords PASSWORDS] -domain DOMAIN [-dc-ip <ip_address>] [-threads THREADS] [-outputfile OUTPUTFILE] [-outputusers OUTPUTUSERS]
                [-no-save-ticket]
[...]
```
Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
