From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] checkpwn: init at 0.5.6
Date: Sun, 21 May 2023 07:59:50 +0000
Message-ID: <233137.r1435489920@nixpkgs.nixlore.dev>
In-Reply-To: <233137@nixpkgs.nixlore.dev>
References: <233137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233137#pullrequestreview-1435489920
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
- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/233137#issuecomment-1556110781)
- [ ] all depending packages build
- [x] tested on x86_64
```bash
...ew/pr-233137]$ ./results/checkpwn/bin/checkpwn -h

The following error was encountered: "Usage: checkpwn { pass | acc (<username> | <email> | <filename>.ls) | register <apikey> }"

If you think this is a bug, please report it in the project repository.
```
Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
