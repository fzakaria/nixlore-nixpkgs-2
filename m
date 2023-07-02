From: "accelbread" <accelbread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/usbguard: add USBGuard dbus daemon option
Date: Sun, 02 Jul 2023 16:49:03 +0000
Message-ID: <237477.c1616729016@nixpkgs.nixlore.dev>
In-Reply-To: <237477@nixpkgs.nixlore.dev>
References: <237477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237477#issuecomment-1616729016
X-GitHub-Login: accelbread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yup, Gnome's default mode (`usb-protection-mode` = `lockscreen`) only blocks devices other than keyboards and mice on the lockscreen, to prevent users from locking themselves out. The usual usbguard experience where Gnome leaves your rules alone and only adds notifications can be obtained with `usb-protection-mode` = `always`. 

(This setting is under `/org/gnome/desktop/privacy/` in dconf).
