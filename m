From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockle: 0.3.10 -> 0.3.11
Date: Tue, 02 Mar 2021 13:43:59 +0000
Message-ID: <114841.r601827562@nixpkgs.nixlore.dev>
In-Reply-To: <114841@nixpkgs.nixlore.dev>
References: <114841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114841#pullrequestreview-601827562
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/114841#issuecomment-788913031)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-114841]$ ./results/dockle/bin/dockle -v
dockle version 0.3.11
...
ew/pr-114841]$ ./results/dockle/bin/dockle -d httpd
2021-03-02T14:40:58.936+0100    DEBUG   There is no .dockleignore file
2021-03-02T14:40:58.936+0100    DEBUG   Fetch latest version from github
2021-03-02T14:40:59.434+0100    DEBUG   Start assessments...
[...]
```

Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
