From: "someplaceguy" <someplaceguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Strange nondeterministic boot failure when `boot.initrd.systemd.enable=true`
Date: Mon, 24 Jul 2023 03:53:08 +0000
Message-ID: <245089.c1647158363@nixpkgs.nixlore.dev>
In-Reply-To: <245089@nixpkgs.nixlore.dev>
References: <245089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245089#issuecomment-1647158363
X-GitHub-Login: someplaceguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that the full log that I provided for this issue is a bit confusing because there are many events that happen twice (such as the activation script running and switching root):

1. The first one, which is when switching the root fails
2. The second one, which happens after I press Enter and the system succeeds booting

So I hope you don't get confused because of this.

If you only want to look at events that happened up until the failure, search for the `Started Emergency Shell` string and ignore any lines after that.
