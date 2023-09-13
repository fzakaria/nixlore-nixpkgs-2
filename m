From: "NovaViper" <NovaViper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/howdy: init
Date: Wed, 13 Sep 2023 18:15:11 +0000
Message-ID: <216245.c1718101110@nixpkgs.nixlore.dev>
In-Reply-To: <216245@nixpkgs.nixlore.dev>
References: <216245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216245#issuecomment-1718101110
X-GitHub-Login: NovaViper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Right, the driver cannot be generated as it's an interactive process. That's why you have to run `sudo linux-enable-ir-emitter configure` manually, once.

Ah ok! So that's what the systemd service does? I noticed when I ran `sudo linux-enable-ir-emitter configure` manually the system would say the "/usr/libexec/linux-enable-ir-emitter/driver-generator" is missing.

~~Also it just randomly started working between me adding `services.linux-enable-ir-emitter.device = "video2";` and running the `linux-enable-ir-emitter run` command a couple of times; not 100% sure what made it work but it works now and it's fast 👍🏾~~
See reply below
