From: "TLATER" <TLATER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: git 2.35.2 breaks nixos-rebuild with flake repo owned by non-root user
Date: Mon, 25 Apr 2022 22:25:39 +0000
Message-ID: <169193.c1109101634@nixpkgs.nixlore.dev>
In-Reply-To: <169193@nixpkgs.nixlore.dev>
References: <169193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169193#issuecomment-1109101634
X-GitHub-Login: TLATER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To spell out @NickCao 's work-around, you can use `nixos-rebuild --use-remote-sudo` for your local system as well, which is both ingenious and a bit silly (and will from now on be how I invoke `nixos-rebuild` in general).
