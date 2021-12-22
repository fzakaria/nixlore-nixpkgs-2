From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: A question on systemd IPAccounting=yes & IPAddressDeny=any
Date: Wed, 22 Dec 2021 16:27:48 +0000
Message-ID: <151770.c999706609@nixpkgs.nixlore.dev>
In-Reply-To: <151770@nixpkgs.nixlore.dev>
References: <151770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151770#issuecomment-999706609
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That seems to be the case. I wonder the security implications. Are there any common cases where a RCE might be able to make use of this behaviour? Maybe replacing current binary via execve() or so.

From the top of my head: They'd have to be able to create a process that *is not* a child of the process that is being exploited. That would required another process in the namespace to exist.
