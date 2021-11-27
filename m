From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Systemd-boot fails to recognize keyboard input on some systems
Date: Sat, 27 Nov 2021 12:39:24 +0000
Message-ID: <143847.c980577723@nixpkgs.nixlore.dev>
In-Reply-To: <143847@nixpkgs.nixlore.dev>
References: <143847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/143847#issuecomment-980577723
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nixos unstable has three changes https://nixpk.gs/pr-tracker.html?pr=140046, https://nixpk.gs/pr-tracker.html?pr=144422, and https://nixpk.gs/pr-tracker.html?pr=144429. 

If your bootloader is currently broken with the problems listed in this bug `nixos-rebuild --install-bootloader boot/switch` will overwrite the broken bootloader. If that does not fix your machine you will need to start from zero using the above comments as guides.
