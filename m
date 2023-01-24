From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Espressobin firmware
Date: Tue, 24 Jan 2023 01:38:05 +0000
Message-ID: <211673.c1401291040@nixpkgs.nixlore.dev>
In-Reply-To: <211673@nixpkgs.nixlore.dev>
References: <211673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211673#issuecomment-1401291040
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Converted to draft, as AFAIUI this is incomplete, do tell if I got this wrong. I'm understanding from this:

> Here, u-boot is built without referencing arm-trusted-firmware, and then armTrustedFirmwareA3700 would bring u-boot.bin, wtmi_app.bin, and a few other files that I haven't understood how to bring into Nix

So you've not produced a firmware that you have used on your hardware yet, right?

No worries if you haven't yet, we can look and sort this out! I just wanted to signal it accurately in the PR :)
