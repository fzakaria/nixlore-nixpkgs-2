From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sad: 0.4.17 -> 0.4.20
Date: Sun, 13 Feb 2022 17:33:42 +0000
Message-ID: <159740.r881023883@nixpkgs.nixlore.dev>
In-Reply-To: <159740@nixpkgs.nixlore.dev>
References: <159740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159740#pullrequestreview-881023883
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/159740#issuecomment-1038284013)
- [ ] all depending packages build
- [x] tested on x86_64
```bash
...ew/pr-159740]$ ./results/sad/bin/sad 
error: The following required arguments were not provided:
    <PATTERN>
[...]
```
Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
