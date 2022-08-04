From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd initrd doesn't restore backlight levels
Date: Thu, 04 Aug 2022 09:07:34 +0000
Message-ID: <178345.c1204978073@nixpkgs.nixlore.dev>
In-Reply-To: <178345@nixpkgs.nixlore.dev>
References: <178345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/178345#issuecomment-1204978073
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be clear, I don't think the goal should be to restore backlight levels *in the initrd*. At least that's not what this issue is about. The goal is the restore backlight levels *at all*, which currently doesn't happen for me when using the systemd initrd.
