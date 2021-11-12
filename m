From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] levant: init at 0.3.0
Date: Fri, 12 Nov 2021 09:18:32 +0000
Message-ID: <145548.r804563099@nixpkgs.nixlore.dev>
In-Reply-To: <145548@nixpkgs.nixlore.dev>
References: <145548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145548#pullrequestreview-804563099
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
- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/145548#issuecomment-966945108)
- [ ] all depending packages build
- [x] tested on x86_64
```bash
...ew/pr-145548]$ ./results/levant/bin/levant 
Usage: levant [--version] [--help] <command> [<args>]

Available commands are:
    deploy       Render and deploy a Nomad job from a template
[...]                                                                                                              │
```
Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
