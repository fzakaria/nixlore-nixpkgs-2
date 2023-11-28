From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VirtualBox Guest Additions screen resizing not working with VMSVGA since recent update
Date: Tue, 28 Nov 2023 11:20:34 +0000
Message-ID: <243671.c1829622857@nixpkgs.nixlore.dev>
In-Reply-To: <243671@nixpkgs.nixlore.dev>
References: <243671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243671#issuecomment-1829622857
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Clipboard etc. should also work without auto-resizing.  Is `virtualisation.virtualbox.guest.enable = true;` enabled in your config?  Is any of the vboxclient-Processes running when you're logged in (`ps aux | grep -i vbox`)?
