From: "TLATER" <TLATER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: git 2.35.2 breaks nixos-rebuild with flake repo owned by non-root user
Date: Tue, 26 Apr 2022 12:59:37 +0000
Message-ID: <169193.c1109767074@nixpkgs.nixlore.dev>
In-Reply-To: <169193@nixpkgs.nixlore.dev>
References: <169193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169193#issuecomment-1109767074
X-GitHub-Login: TLATER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there a reason not to make `--use-remote-sudo` the default behaviour?

Having the toggle is desirable for systems where you don't have sudo, and want to hand-craft permissions with any of the non-sudo permissions management options instead. But in those cases it's not really harmful and should show a pretty obvious error message. I can't really see a reason not to invert that flag.
