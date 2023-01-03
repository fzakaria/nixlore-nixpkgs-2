From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ephemeral rootfs setup: root user doesn't get password set
Date: Tue, 03 Jan 2023 17:11:12 +0000
Message-ID: <208766.c1370019569@nixpkgs.nixlore.dev>
In-Reply-To: <208766@nixpkgs.nixlore.dev>
References: <208766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208766#issuecomment-1370019569
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So reading over the Perl script more, it actually does still do some merge-ish logic even when `mutableUsers = false` (rather than just obliterating `/etc/{passwd,shadow,group}` like I had assumed)

I'm assuming you do not have an ephemeral rootfs then @tejing1?
