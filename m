From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libv4l: 1.20.0 -> 1.22.1
Date: Mon, 21 Feb 2022 07:07:26 +0000
Message-ID: <143322.r888267251@nixpkgs.nixlore.dev>
In-Reply-To: <143322@nixpkgs.nixlore.dev>
References: <143322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143322#pullrequestreview-888267251
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Overnight I rebuilt a subset of reverse deps, including `vlc` which is the most critical one.
```session
$ nixpkgs-review pr 143322 -p libv4l -p v4l-utils -p vlc -p mediastreamer -p xine-lib -p simplescreenrecorder -p unicap
```
Result of `nixpkgs-review pr 143322` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages built:

- libv4l
- mediastreamer
- simplescreenrecorder
- v4l-utils
- vlc
- xine-lib

Reviewed-by: c0bw3b <c0bw3b@users.noreply.github.com>
