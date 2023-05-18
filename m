From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xfce4-power-manager applet keeps crashing when clicked
Date: Thu, 18 May 2023 12:38:49 +0000
Message-ID: <187864.c1552991420@nixpkgs.nixlore.dev>
In-Reply-To: <187864@nixpkgs.nixlore.dev>
References: <187864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/187864#issuecomment-1552991420
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> #2  0x00007fd40f06acec battery_device_remove_pix (libxfce4powermanager.so + 0x9cec)
> #3  0x00007fd40f06b8f4 power_manager_button_update_device_icon_and_details (libxfce4powermanager.so + 0xa8f4)
> ```


Please re-open if you are still having this in 4.18.1, which has fix for https://gitlab.xfce.org/xfce/xfce4-power-manager/-/issues/18
