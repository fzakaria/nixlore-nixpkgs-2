From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scponly: init at 4.8
Date: Sat, 16 Jan 2021 14:43:12 +0000
Message-ID: <109452.c761574711@nixpkgs.nixlore.dev>
In-Reply-To: <109452@nixpkgs.nixlore.dev>
References: <109452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109452#issuecomment-761574711
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse I tried the following steps:

- enabling it with the `--enable-chrooted-binary` config flag
- adding a suid wrapper
- using the suid wrapper as the shell

It didn't seem to make a difference, I was still able to see outside the home directory. Perhaps I was missing a step. I was also wondering if perhaps systemd could provide some sort of user jail but I couldn't find anything.
