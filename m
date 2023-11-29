From: "dlouwers" <dlouwers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VirtualBox Guest Additions screen resizing not working with VMSVGA since recent update
Date: Wed, 29 Nov 2023 11:53:51 +0000
Message-ID: <243671.c1831752076@nixpkgs.nixlore.dev>
In-Reply-To: <243671@nixpkgs.nixlore.dev>
References: <243671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243671#issuecomment-1831752076
X-GitHub-Login: dlouwers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Surprisingly it looks like having a regular user already breaks it a little. When I log in with a non-root user it complains that it failed to register resizing support. However the second time I log in it is ok, though resizing takes about 20 seconds, where as root it is nearly instant.
As soon as I either enable the GDM display manager or the Gnome desktopmanager resizing stops working both for root and regular users.
