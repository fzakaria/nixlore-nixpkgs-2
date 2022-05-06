From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apkeep: 0.11.0 -> 0.12.0
Date: Fri, 06 May 2022 16:50:50 +0000
Message-ID: <171741.r964913625@nixpkgs.nixlore.dev>
In-Reply-To: <171741@nixpkgs.nixlore.dev>
References: <171741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171741#pullrequestreview-964913625
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/171741#issuecomment-1119809088)
- [ ] all depending packages build
- [x] tested on x86_64
```bash
...ew/pr-171741]$ ./results/apkeep/bin/apkeep 
error: The following required arguments were not provided:
    --app <app>

USAGE:
    apkeep <-a app_id[@version] | -c csv [-f field] [-v version_field]> [-d download_source] [-r parallel] OUTPATH

For more information try --help
[...]
```
Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
