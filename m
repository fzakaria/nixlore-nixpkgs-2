From: "kurnevsky" <kurnevsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xscreensaver warning
Date: Thu, 15 Jul 2021 20:18:38 +0000
Message-ID: <130218.c880986138@nixpkgs.nixlore.dev>
In-Reply-To: <130218@nixpkgs.nixlore.dev>
References: <130218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130218#issuecomment-880986138
X-GitHub-Login: kurnevsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just tried again with
```
  security.wrappers.xscreensaver-auth.source =
    "${pkgs.xscreensaver}/libexec/xscreensaver/xscreensaver-auth";
```
and `xscreensaver` still complains. Probably the problem is that it's located in `libexec` but not sure how it's resolved.
