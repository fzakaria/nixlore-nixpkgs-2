From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ydotool: 1.0.3 -> 1.0.4
Date: Mon, 06 Feb 2023 01:18:03 +0000
Message-ID: <214813.r1284421178@nixpkgs.nixlore.dev>
In-Reply-To: <214813@nixpkgs.nixlore.dev>
References: <214813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214813#pullrequestreview-1284421178
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

ran into this error when trying to run `ydotoold`
```
xinput command not found in `/usr/bin/xinput', not disabling mouser pointer acceleration
```

probably caused by [this](https://github.com/ReimuNotMoe/ydotool/blob/57ba7d0af525e82da2de0e275d169477f293b197/Daemon/ydotoold.c#L357)
