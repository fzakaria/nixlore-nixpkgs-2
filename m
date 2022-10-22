From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS on Raspberry Pi 4 Model B | bluetoothctl issue: No default controller available
Date: Sat, 22 Oct 2022 01:14:53 +0000
Message-ID: <123725.c1287569619@nixpkgs.nixlore.dev>
In-Reply-To: <123725@nixpkgs.nixlore.dev>
References: <123725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123725#issuecomment-1287569619
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not well-versed in it either, but I only needed the `dtparam=krnbt=on` line. That worked for me in NixOS (with the default kernel) and also in Raspberry Pi OS (with the `btattach` systemd units disabled).

Your post says `dtparm`, but it should be `dtparam` - did the same typo make it into your config?
