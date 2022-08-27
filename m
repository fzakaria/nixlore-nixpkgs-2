From: "Sciencentistguy" <Sciencentistguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/plex: specify PIDFile in systemd service
Date: Sat, 27 Aug 2022 19:56:07 +0000
Message-ID: <188513.c1229256358@nixpkgs.nixlore.dev>
In-Reply-To: <188513@nixpkgs.nixlore.dev>
References: <188513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188513#issuecomment-1229256358
X-GitHub-Login: Sciencentistguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, that's interesting. I still think it is worth telling systemd where the PID file is anyway.

As I understand it, systemd recommends putting PID files in `/run`, which is often (always?) cleared on boot. So it should probably be aware of a persistent PIDFile.
