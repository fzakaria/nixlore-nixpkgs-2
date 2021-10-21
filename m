From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.pyatome: init at 0.1.1
Date: Thu, 21 Oct 2021 20:32:32 +0000
Message-ID: <142334.r786171872@nixpkgs.nixlore.dev>
In-Reply-To: <142334@nixpkgs.nixlore.dev>
References: <142334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142334#pullrequestreview-786171872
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
- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/142334#issuecomment-948975866)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-142334]$ ./results/python38Packages.pyatome/bin/pyatome 
usage: pyatome [-h] -u USERNAME -p PASSWORD [--debug] [--period {day,week,month,year}] {live,consumption}
pyatome: error: the following arguments are required: -u/--username, -p/--password, action


```

Looks good to me.

PR to get SyntaxWarning fixed: https://github.com/BaQs/pyAtome/pull/12

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
