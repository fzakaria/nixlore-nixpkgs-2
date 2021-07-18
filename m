From: "kurnevsky" <kurnevsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xscreensaver warning
Date: Sun, 18 Jul 2021 15:53:26 +0000
Message-ID: <130218.c882078146@nixpkgs.nixlore.dev>
In-Reply-To: <130218@nixpkgs.nixlore.dev>
References: <130218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130218#issuecomment-882078146
X-GitHub-Login: kurnevsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It stops complaining if I call this wrapper myself before starting xscreensaver, but not sure if it's correct way to do it and it really takes effect.

Checked - when `xscreensaver-auth --init` is called it just sets oom score to the parent process, so it has to be called directly by xscreensaver.
