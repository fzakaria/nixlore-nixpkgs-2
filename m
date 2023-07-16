From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: Formally deprecate `boot.loader.raspberryPi`
Date: Sun, 16 Jul 2023 15:49:45 +0000
Message-ID: <241534.c1637124527@nixpkgs.nixlore.dev>
In-Reply-To: <241534@nixpkgs.nixlore.dev>
References: <241534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241534#issuecomment-1637124527
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@samueldr Sorry, I have a question: I don't know much about the details of these parameters, but I do use `boot.loader.raspberryPi.firmwareConfig` to append some options to `/boot/config.txt` (which indeed appends these lines, and the lines do actually do something). What would be the new way to do this? This is on a Raspberry Pi 4 by the way.
