From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: option boot.loader.grub.memtest86.enable not taking effect for iso image builds
Date: Tue, 07 Sep 2021 07:55:05 +0000
Message-ID: <136891.c914077507@nixpkgs.nixlore.dev>
In-Reply-To: <136891@nixpkgs.nixlore.dev>
References: <136891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136891#issuecomment-914077507
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be required to be optional, as AFAIUI the passmark memtest86+ binary is not Free software, and might not be redistributable here.
