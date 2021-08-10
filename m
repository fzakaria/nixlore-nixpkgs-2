From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yt-dlp: 2021.07.21 -> 2021.08.02
Date: Tue, 10 Aug 2021 10:56:42 +0000
Message-ID: <133351.r726291467@nixpkgs.nixlore.dev>
In-Reply-To: <133351@nixpkgs.nixlore.dev>
References: <133351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133351#pullrequestreview-726291467
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/133351#issuecomment-895929648)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-133351]$ ./results/python38Packages.yt-dlp/bin/yt-dlp 
Usage: yt-dlp [OPTIONS] URL [URL...]

yt-dlp: error: You must provide at least one URL.
Type yt-dlp --help to see a list of all options.
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
