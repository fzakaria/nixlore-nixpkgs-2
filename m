From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Systemd-boot fails to recognize keyboard input on some systems
Date: Fri, 26 Nov 2021 11:47:38 +0000
Message-ID: <143847.c979919863@nixpkgs.nixlore.dev>
In-Reply-To: <143847@nixpkgs.nixlore.dev>
References: <143847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/143847#issuecomment-979919863
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still can't press any keys while in boot menu - I just updated to 73369f8d0864854d1acfa7f1e6217f7d6b6e3fa1 which includes the systemd patch added in #144422 . I also ran `sudo bootctl install` before I ran `nixos-rebuild` to this nixpkgs revision in order to solve the `could not find any previously installed systemd-boot` issue. How can I further debug this?
