From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frei: init at 0.1.0
Date: Mon, 31 Oct 2022 15:44:42 +0000
Message-ID: <198521.r1162110293@nixpkgs.nixlore.dev>
In-Reply-To: <198521@nixpkgs.nixlore.dev>
References: <198521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198521#pullrequestreview-1162110293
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

- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/198521#issuecomment-1297284060)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-198521]$ ./results/frei/bin/frei 
 ╭───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────╮
 │ Mem:  3.42 G            21.05 G                                                                                                   │ 
 ├───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────┤ 
 │ Swp:                                                                                                                              │ 
 ╰───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────╯

```

Looks good to me. TUI works.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
