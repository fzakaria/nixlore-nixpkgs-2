From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clair: 4.1.0 -> 4.1.1
Date: Thu, 17 Jun 2021 14:57:57 +0000
Message-ID: <127187.r686424119@nixpkgs.nixlore.dev>
In-Reply-To: <127187@nixpkgs.nixlore.dev>
References: <127187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127187#pullrequestreview-686424119
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/127187#issuecomment-863309942)
- [x] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-127187]$ ./results/clair/bin/clair -h
Usage of ./results/clair/bin/clair:
  -conf value
    	The file system path to Clair's config file.
  -mode value
    	The operation mode for this server. (default combo)
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
