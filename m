From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.05] bandwhich: 0.20.0 -> unstable-2023-09-11
Date: Mon, 18 Sep 2023 15:57:47 +0000
Message-ID: <255852.c1723798569@nixpkgs.nixlore.dev>
In-Reply-To: <255852@nixpkgs.nixlore.dev>
References: <255852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255852#issuecomment-1723798569
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Needs `rustc >= 1.70`, but `23.05` is on `1.69` and will stay on that version (as we don't backport new rust versions).

> ```
> error: package `bandwhich v0.20.0 (/build/source)` cannot be built because it requires rustc 1.70.0 or newer, while the currently active rustc version is 1.69.0
> ```

Closing.
