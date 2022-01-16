From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME and accountsservice are acting up
Date: Sun, 16 Jan 2022 19:42:08 +0000
Message-ID: <155157.c1013939092@nixpkgs.nixlore.dev>
In-Reply-To: <155157@nixpkgs.nixlore.dev>
References: <155157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155157#issuecomment-1013939092
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I looked through your gnome-related configuration and I don't see anything out of the ordinary.

With the account issue I experience the same as you do. So I have to check why it happens on my system.

But with the mounting issue could you try to enable:
`services.gvfs.enable = true;`
and see if it helps with automounting. If that does not help try to see what shows up in the logs: `journalctl -xe` when you plug in an usb device
