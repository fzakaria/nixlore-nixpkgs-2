From: "tbaumann" <tbaumann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coolercontrol: init at 1.1.1
Date: Mon, 20 Nov 2023 12:10:54 +0000
Message-ID: <248972.c1818949095@nixpkgs.nixlore.dev>
In-Reply-To: <248972@nixpkgs.nixlore.dev>
References: <248972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248972#issuecomment-1818949095
X-GitHub-Login: tbaumann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> BTW: Those last lines make me a bit nervous: `crit = +210.0°C`. Should I change anything?

Many drivers don't come with sensible defaults. You could manually set those via https://linux.die.net/man/5/sensors.conf overrides. But it's not really worth it.
