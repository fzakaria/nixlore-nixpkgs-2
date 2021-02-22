From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PipeWire status tracking issue
Date: Mon, 22 Feb 2021 15:59:34 +0000
Message-ID: <102547.c783477704@nixpkgs.nixlore.dev>
In-Reply-To: <102547@nixpkgs.nixlore.dev>
References: <102547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102547#issuecomment-783477704
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The environment variable (`PIPEWIRE_CONFIG_FILE`) is only set for the systemd service, but you can get its value from `/etc/systemd/user/pipewire.service.d/overrides.conf` if you would like to see what it's set to.
