From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hardware.video.hidpi.enable fails to set the console font early with systemd stage 1
Date: Sat, 04 Jun 2022 09:24:54 +0000
Message-ID: <172403.c1146576343@nixpkgs.nixlore.dev>
In-Reply-To: <172403@nixpkgs.nixlore.dev>
References: <172403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172403#issuecomment-1146576343
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does it work when you do `boot.initrd.systemd.additionalUpstreamUnits = [ "systemd-vconsole-setup.service" ]`?
