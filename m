From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nginx fails during "nixos-rebuild switch"
Date: Fri, 16 Jun 2023 18:44:59 +0000
Message-ID: <150050.c1595135165@nixpkgs.nixlore.dev>
In-Reply-To: <150050@nixpkgs.nixlore.dev>
References: <150050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/150050#issuecomment-1595135165
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's more of a systemd issue. Maybe check if '/run/systemd/unit-root/` exists and if not, give your machine a reboot.
