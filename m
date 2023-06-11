From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS on Raspberry Pi 4 Model B | bluetoothctl issue: No default controller available
Date: Sun, 11 Jun 2023 00:23:29 +0000
Message-ID: <123725.c1585871254@nixpkgs.nixlore.dev>
In-Reply-To: <123725@nixpkgs.nixlore.dev>
References: <123725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123725#issuecomment-1585871254
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tstat I finally managed to build and deploy to my raspberry pi, and now it can't find bluetooth. I double-checked and the `/boot/config.txt` does indeed have `dtparam=krnbt=on`, but `rfkill` doesn't list bluetooth and `bluetoothctl` says there's no default controller. The only thing I omitted from your example was the `bluez-tools` package, since I'm not sure what that's for (and the source repo lists it as a beta and hasn't had any commits in almost 3 years), but that shouldn't affect anything AFAICT.

Do you have any idea what's wrong?

EDIT: I'm going to file an issue on your repo for this instead.
