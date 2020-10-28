From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] you-get: 0.4.1456 -> 0.4.1475
Date: Wed, 28 Oct 2020 22:39:20 +0000
Message-ID: <101885.c718249000@nixpkgs.nixlore.dev>
In-Reply-To: <101885@nixpkgs.nixlore.dev>
References: <101885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101885#issuecomment-718249000
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM.
```
[nix-shell:~/.cache/nixpkgs-review/pr-101885]$ you-get 'https://www.youtube.com/watch?v=jNQXAC9IVRw'
site:                YouTube
title:               Me at the zoo
stream:
    - itag:          18
      container:     mp4
      quality:       small
      size:          0.8 MiB (790527 bytes)
    # download-with: you-get --itag=18 [URL]

Downloading Me at the zoo.mp4 ...
 100% (  0.8/  0.8MB) ├██████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████████┤[1/1]    5 MB/s

Saving Me at the zoo.en.srt ... Done.
```
Result of `nixpkgs-review pr 101885` [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- you-get
