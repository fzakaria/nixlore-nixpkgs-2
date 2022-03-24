From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: networkd - applying links requires restart systemd-udev-trigger.service
Date: Thu, 24 Mar 2022 23:59:27 +0000
Message-ID: <165714.c1078516040@nixpkgs.nixlore.dev>
In-Reply-To: <165714@nixpkgs.nixlore.dev>
References: <165714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/165714#issuecomment-1078516040
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

actually, even worse, it seems I have to keep doing this if I unplug/replug the device, even with the link already in place and having been visible to systemd/udev.
