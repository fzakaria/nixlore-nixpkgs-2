From: "NovaViper" <NovaViper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/howdy: init
Date: Thu, 14 Sep 2023 04:40:13 +0000
Message-ID: <216245.c1718753452@nixpkgs.nixlore.dev>
In-Reply-To: <216245@nixpkgs.nixlore.dev>
References: <216245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216245#issuecomment-1718753452
X-GitHub-Login: NovaViper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Right, the driver cannot be generated as it's an interactive process. That's why you have to run `sudo linux-enable-ir-emitter configure` manually, once.

I just reread this again and realized I made a mistake. That command you mentioned doesn't actually work, it just says the "/usr/libexec/linux-enable-ir-emitter/driver-generator" doesn't exist when I go to run it. Howdy itself is working and the IR light turns on but the beam isn't blinking (it normally does when I use Windows Hello). Additionally because of the generator file being missing, it also breaks the systemd service (which also breaks the `nixos-build switch` process).
