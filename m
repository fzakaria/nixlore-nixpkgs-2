From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chezmoi: 2.0.8 -> 2.0.9
Date: Sat, 10 Apr 2021 13:57:30 +0000
Message-ID: <118968.r632923164@nixpkgs.nixlore.dev>
In-Reply-To: <118968@nixpkgs.nixlore.dev>
References: <118968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118968#pullrequestreview-632923164
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/118968#issuecomment-817138488)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-118968]$ ./results/chezmoi/bin/chezmoi doctor
RESULT    CHECK                MESSAGE
warning   version              v2.0.9, built by nixpkgs
ok        os-arch              linux/amd64
[...]
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
