From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd (pid 1) segfault on nixos-rebuild switch on nixos-unstable, perhaps unmountable mountpoint related?
Date: Thu, 25 Nov 2021 11:42:35 +0000
Message-ID: <147103.c979133246@nixpkgs.nixlore.dev>
In-Reply-To: <147103@nixpkgs.nixlore.dev>
References: <147103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147103#issuecomment-979133246
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As per the stable policy we can't touch systemd until after the release (or so). Lets pick this up after that is done...

Oh.
I can agree we don't want the rebase, but surely we want the fix patch? pid1 crash means people losing access to remote systems... I'll definitely be running with the patch on my system so I don't really care but it doesn't seem optimal.
