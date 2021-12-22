From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: A question on systemd IPAccounting=yes & IPAddressDeny=any
Date: Wed, 22 Dec 2021 22:32:49 +0000
Message-ID: <151770.c999919857@nixpkgs.nixlore.dev>
In-Reply-To: <151770@nixpkgs.nixlore.dev>
References: <151770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151770#issuecomment-999919857
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@evrim process becoming a child of pid 1 doesn't magically make seccomp filters disappear, it's still a children of the initially limited process.

That being said I agree with @flokli, that's not a nixos/nixpkgs question -- I'll just close this. Feel free to post a link to a systemd issue here if you create one, or reopen if you disagree
