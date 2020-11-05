From: "vikanezrimaya" <vikanezrimaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: system.autoUpgrade: run when shutting down
Date: Thu, 05 Nov 2020 06:55:12 +0000
Message-ID: <102745.c722182557@nixpkgs.nixlore.dev>
In-Reply-To: <102745@nixpkgs.nixlore.dev>
References: <102745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102745#issuecomment-722182557
X-GitHub-Login: vikanezrimaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For system upgrades on shutdown, probably worth introducing another systemd unit that is part of a shutdown target. Same as auto-upgrade now, but uses `switch-to-configuration boot` instead of `switch`.
