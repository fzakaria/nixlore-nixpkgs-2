From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] duply: 2.2 -> 2.3
Date: Sat, 23 Jan 2021 08:11:39 +0000
Message-ID: <110409.r574745824@nixpkgs.nixlore.dev>
In-Reply-To: <110409@nixpkgs.nixlore.dev>
References: <110409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110409#pullrequestreview-574745824
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package build (see https://github.com/NixOS/nixpkgs/pull/110409#issuecomment-765886797
- [ ] all depending packages build
- [x] executables tested on x86_64

```bash
...ew/pr-110409]$ ./results/duply/bin/duply -h
VERSION:
   version 2.3
  (http://duply.net)
  
DESCRIPTION: 
  Duply deals as a wrapper for the mighty duplicity magic.
  It simplifies running duplicity with cron or on command line by:

    - keeping recurring settings in profiles per backup job
[...]
```

Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
