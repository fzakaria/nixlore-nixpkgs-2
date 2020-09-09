From: "Patryk27" <Patryk27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lxd: Download Alpine image instead of relying on external source
Date: Wed, 09 Sep 2020 17:47:03 +0000
Message-ID: <97550.c689718077@nixpkgs.nixlore.dev>
In-Reply-To: <97550@nixpkgs.nixlore.dev>
References: <97550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97550#issuecomment-689718077
X-GitHub-Login: Patryk27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@worldofpeace could you try again? I've added `machine.wait_for_file("/var/lib/lxd/unix.socket")` to ensure that LXD's socket has been actually initialized.
