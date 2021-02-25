From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lazygit: 0.24.2 -> 0.25.1
Date: Thu, 25 Feb 2021 12:22:42 +0000
Message-ID: <114349.r598505796@nixpkgs.nixlore.dev>
In-Reply-To: <114349@nixpkgs.nixlore.dev>
References: <114349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114349#pullrequestreview-598505796
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/114349#issuecomment-785856477)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
ew/pr-114349]$ ./results/lazygit/bin/lazygit -v
commit=, build date=, build source=nix, version=0.25.1, os=linux, arch=amd64

[nix-shell:~/.cache/nixpkgs-review/pr-114349]$ ./results/lazygit/bin/lazygit -h
lazygit

  Flags: 
    -h --help               Displays help with available flag, subcommand, and positional value parameters.
[...]
```

Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
