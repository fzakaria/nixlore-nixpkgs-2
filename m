From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/plasma5: don't manually set runUsingSystemd if it's enabled
Date: Mon, 24 Jul 2023 20:10:24 +0000
Message-ID: <244985.c1648536881@nixpkgs.nixlore.dev>
In-Reply-To: <244985@nixpkgs.nixlore.dev>
References: <244985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244985#issuecomment-1648536881
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What happens when one sets their system to run plasma without systemd once (or currently was using the option for cargo-culting/legacy reasons), runs it at least once, then sets that again to boot with systemd?

Wouldn't it still be false?

What will happen when this is false, and systemd boot is requested?
