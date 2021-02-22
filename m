From: "chvp" <chvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PipeWire status tracking issue
Date: Mon, 22 Feb 2021 17:19:01 +0000
Message-ID: <102547.c783533235@nixpkgs.nixlore.dev>
In-Reply-To: <102547@nixpkgs.nixlore.dev>
References: <102547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102547#issuecomment-783533235
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, it's from journalctl output that I got that, not from trying to run the binaries manually. `systemctl --user cat pipewire{,-pulse}.service` contained the correct env variable as well, so I'm not sure what was going wrong. This was after a clean reboot.
