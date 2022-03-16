From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.docx2txt: init at 0.8
Date: Wed, 16 Mar 2022 08:40:52 +0000
Message-ID: <164334.r911263257@nixpkgs.nixlore.dev>
In-Reply-To: <164334@nixpkgs.nixlore.dev>
References: <164334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164334#pullrequestreview-911263257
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
- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/164293#issuecomment-1068866874)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-164293]$ ./results/gomi/bin/gomi -h
Usage:
  gomi [OPTIONS]

Application Options:
  -b, --restore           Restore deleted file
[...]
```

Looks good to me.

A future improvement could be to set the `ldflags` to be able the show the version in the output.

```bash
...ew/pr-164293]$ ./results/gomi/bin/gomi --version
unset (unset)
```

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
