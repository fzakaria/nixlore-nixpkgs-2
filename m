From: "priegger" <priegger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cadvisor loggs error: "zfs": executable file not found in $PATH
Date: Sat, 28 Nov 2020 20:54:08 +0000
Message-ID: <105139.c735289316@nixpkgs.nixlore.dev>
In-Reply-To: <105139@nixpkgs.nixlore.dev>
References: <105139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105139#issuecomment-735289316
X-GitHub-Login: priegger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see 2 ways of fixing this:
- Making cadvisor depend on zfs and add it to the PATH using wrapProgram.
- Adding zfs to the systemd service PATH.
