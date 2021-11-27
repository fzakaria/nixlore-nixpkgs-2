From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Printer is not recognized when SANE is enabled
Date: Sat, 27 Nov 2021 12:26:02 +0000
Message-ID: <147217.c980566832@nixpkgs.nixlore.dev>
In-Reply-To: <147217@nixpkgs.nixlore.dev>
References: <147217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147217#issuecomment-980566832
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  After disabling it and running nixos-rebuild switch, the printer is again immediately recognized, but obviously the scanner doesn't work.


that is extremely puzzling, as sane is enabled or disabled though an environment variable that cannot be changed by a mere nixos-rebuild switch. you need to reboot or to logout/login to effectively toggle it.
