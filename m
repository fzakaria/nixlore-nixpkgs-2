From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pantheon.evince: init
Date: Sat, 16 Oct 2021 16:44:02 +0000
Message-ID: <140828.c944951040@nixpkgs.nixlore.dev>
In-Reply-To: <140828@nixpkgs.nixlore.dev>
References: <140828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140828#issuecomment-944951040
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bobby285271 thanks.

The patch fails now. Can you have a look?

```
patching sources
applying patch /nix/store/8qh017a2pgxqh8m80l52lymb78nmmpsl-dark-style.patch
patching file meson.build
Hunk #1 FAILED at 155.
1 out of 1 hunk FAILED -- saving rejects to file meson.build.rej
patching file shell/ev-application.c
Hunk #1 FAILED at 30.
1 out of 5 hunks FAILED -- saving rejects to file shell/ev-application.c.rej
patching file shell/meson.build
builder for '/nix/store/w7ykjf6jmhya4ybnvbwm9qw8r30mcqc2-evince-41.2.drv' failed with exit code 1
```
