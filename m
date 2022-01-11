From: "vvs-" <vvs-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cdemu: missing Dbus service (regression)
Date: Tue, 11 Jan 2022 20:15:17 +0000
Message-ID: <154613.c1010325162@nixpkgs.nixlore.dev>
In-Reply-To: <154613@nixpkgs.nixlore.dev>
References: <154613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154613#issuecomment-1010325162
X-GitHub-Login: vvs-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think what may have changed is that cdemu has stopped installing a service file. See Section 14 in its README

Yes, according to its git history it was removed in cdemu-daemon 3.2.5.

> 1. rely on the nixos module, to have dbus activate a systemd service, as in the example

I believe this should be the most straightforward and flexible solution. Also, this is actually recommended by upstream.
