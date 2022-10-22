From: "ChanceHarrison" <ChanceHarrison@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS on Raspberry Pi 4 Model B | bluetoothctl issue: No default controller available
Date: Sat, 22 Oct 2022 01:12:14 +0000
Message-ID: <123725.c1287569059@nixpkgs.nixlore.dev>
In-Reply-To: <123725@nixpkgs.nixlore.dev>
References: <123725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123725#issuecomment-1287569059
X-GitHub-Login: ChanceHarrison
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There's also the [`krnbt` device tree parameter](https://github.com/raspberrypi/firmware/blob/c18d9a5/boot/overlays/README#L216-L218): - @Majiir 

Edit: It works just fine for me, if you type it correctly. 😉

Original text:
For what it's worth, adding `dtparm=krnbt=on` to my `config.txt` and rebooting didn't change anything; I still had to use `btattach` to get `bluetoothctl` to see the controller. Am I doing something obviously wrong? Do I also have to set the `krnbt_baudrate` param? I'm not well-versed in debugging device tree shenanigans.
