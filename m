From: "mig4ng" <mig4ng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] shaq: init at 0.0.1
Date: Sun, 03 Sep 2023 16:43:32 +0000
Message-ID: <253135.r1608552731@nixpkgs.nixlore.dev>
In-Reply-To: <253135@nixpkgs.nixlore.dev>
References: <253135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253135#pullrequestreview-1608552731
X-GitHub-Login: mig4ng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tried it with some music playing on the background and it is working:

```
$ nix run github:figsoda/nixpkgs/shaq#shaq -- --listen
shaq is listening... ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ 100% 0:00:09
Track: Never Gonna Give You Up
Artist: Rick Astley

$ nix shell github:figsoda/nixpkgs/shaq#shaq
$ shaq
usage: shaq [-h] (--listen | --input INPUT) [-d SECS] [-j] [--chunk-size CHUNK_SIZE] [--channels {1,2}] [--sample-rate SAMPLE_RATE]
shaq: error: one of the arguments --listen --input is required
```
---

@figsoda there is just one typo on the PR title, it's version `0.0.1`. Thanks for making the package. I wanted to try it out ❤️ Feel free to add me as a maintainer if you want a extra pair of hands reviewing future versions.

Reviewed-by: mig4ng <mig4ng@users.noreply.github.com>
