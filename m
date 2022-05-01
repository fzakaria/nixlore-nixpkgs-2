From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] makeInitrdNG: Strip more and remove output
Date: Sun, 01 May 2022 13:19:19 +0000
Message-ID: <171134.c1114236595@nixpkgs.nixlore.dev>
In-Reply-To: <171134@nixpkgs.nixlore.dev>
References: <171134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171134#issuecomment-1114236595
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay so I'm not wrapping the required binaries directly into the package instead of relying on `$PATH`.

I also switched the `libc.so.6` string to a `starts_with`
