From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swapspace: init at 1.17
Date: Fri, 23 Sep 2022 14:47:26 +0000
Message-ID: <191225.c1256311470@nixpkgs.nixlore.dev>
In-Reply-To: <191225@nixpkgs.nixlore.dev>
References: <191225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191225#issuecomment-1256311470
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @misuzu, broken swapspace.service(systemd unit) & /etc/swapspace directory with swapspace.conf. Please fix this!

NixOS configuration is managed by [NixOS modules](https://nixos.wiki/wiki/NixOS_modules) which aren't part of packages. You'll have to configure it yourself for now.
