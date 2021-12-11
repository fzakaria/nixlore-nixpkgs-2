From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubectl-tree: init at 0.4.1
Date: Sat, 11 Dec 2021 09:39:00 +0000
Message-ID: <148453.r829517191@nixpkgs.nixlore.dev>
In-Reply-To: <148453@nixpkgs.nixlore.dev>
References: <148453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148453#pullrequestreview-829517191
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
- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/148453#issuecomment-991576087)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-148453]$ ./results/kubectl-tree/bin/kubectl-tree -h
Show sub-resources of the Kubernetes object

Usage:
  kubectl tree KIND NAME [flags]

[...]
```

Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
