From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clair: 4.1.2 -> 4.2.0
Date: Wed, 11 Aug 2021 07:41:46 +0000
Message-ID: <133465.r727154219@nixpkgs.nixlore.dev>
In-Reply-To: <133465@nixpkgs.nixlore.dev>
References: <133465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133465#pullrequestreview-727154219
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/133465#issuecomment-896576605)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-133465]$ ./results/clair/bin/clair -h
Usage of ./results/clair/bin/clair:
  -conf value
    	The file system path to Clair's config file.
  -mode value
    	The operation mode for this server. (default combo)
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
