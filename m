From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `plasmashell -v` segfaults
Date: Mon, 24 Jul 2023 20:12:30 +0000
Message-ID: <220168.c1648539344@nixpkgs.nixlore.dev>
In-Reply-To: <220168@nixpkgs.nixlore.dev>
References: <220168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220168#issuecomment-1648539344
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had this issue, removed a bunch of stuff in `~/.local`, `~/.config` and `~/.cache` and **after a re-login** it worked. I tried starting plasmashell after each item that I removed from the aforementioned directories, but only after the re-login I saw it working, so I do unfortunately not know more specifics.
