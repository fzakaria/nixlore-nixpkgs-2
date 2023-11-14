From: "AnhQuanTrl" <AnhQuanTrl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VirtualBox Guest Additions screen resizing not working with VMSVGA since recent update
Date: Tue, 14 Nov 2023 03:45:39 +0000
Message-ID: <243671.c1809501352@nixpkgs.nixlore.dev>
In-Reply-To: <243671@nixpkgs.nixlore.dev>
References: <243671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243671#issuecomment-1809501352
X-GitHub-Login: AnhQuanTrl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the issue is because the initialization code to start `VBoxClient-all` is in `/etc/gdm/Xsession` but Xsession only get sourced if using X11. It is just a hypothesis though.
