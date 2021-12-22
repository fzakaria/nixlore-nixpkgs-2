From: "evrim" <evrim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: A question on systemd IPAccounting=yes & IPAddressDeny=any
Date: Wed, 22 Dec 2021 16:05:56 +0000
Message-ID: <151770.c999690767@nixpkgs.nixlore.dev>
In-Reply-To: <151770@nixpkgs.nixlore.dev>
References: <151770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151770#issuecomment-999690767
X-GitHub-Login: evrim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That seems to be the case. I wonder the security implications. Are there any common cases where a RCE might be able to make use of this behaviour? Maybe replacing current binary via execve() or so.
