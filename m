From: "tnias" <tnias@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/usbguard: add USBGuard dbus daemon option
Date: Sun, 02 Jul 2023 14:15:57 +0000
Message-ID: <237477.r1509602474@nixpkgs.nixlore.dev>
In-Reply-To: <237477@nixpkgs.nixlore.dev>
References: <237477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237477#pullrequestreview-1509602474
X-GitHub-Login: tnias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I played around with it a bit. The policykit groupfiltering appears to work. (User with group => gnome feature works; user without group => gnome features does not work).

LGTM :+1: 

Side note: A keyboard that would normally be blocked can circumvent the block by being plugged in on the lockscreen of a user that is in IPCAllowedGroups. But i guess this is intended behaviour from gnome to get less bugreports.

Reviewed-by: tnias <tnias@users.noreply.github.com>
