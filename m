From: "TECHNOFAB11" <TECHNOFAB11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] DRAFT: nixos/systemd-boot: add boot counting feature
Date: Wed, 23 Aug 2023 09:28:01 +0000
Message-ID: <250937.c1689610399@nixpkgs.nixlore.dev>
In-Reply-To: <250937@nixpkgs.nixlore.dev>
References: <250937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250937#issuecomment-1689610399
X-GitHub-Login: TECHNOFAB11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Issue with similar problem and some different solutions: #65477
This feature is mostly for errors which arise at boot. One should probably also enable the panic on boot errors and reboot on panic kernel features, so that a server doesn't get stuck in emergency mode but keeps rebooting and thus keeps decreasing the remaining tries of the boot entry
