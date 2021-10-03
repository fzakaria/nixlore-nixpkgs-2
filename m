From: "Dulanjala007" <Dulanjala007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The screen backlight of my laptop cannot be changed using nvidia and gnome wayland
Date: Sun, 03 Oct 2021 01:47:54 +0000
Message-ID: <139627.c932847005@nixpkgs.nixlore.dev>
In-Reply-To: <139627@nixpkgs.nixlore.dev>
References: <139627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139627#issuecomment-932847005
X-GitHub-Login: Dulanjala007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also have this problem with my Asus Rog GL502vmk with Nvidia GTX 1060 (it's the only gpu in the laptop).
with kernel param  "acpi_backlight=vendor" somehow gnome gets the ability to control the backlight via it's controls.
but it didn't create any backlight devices in "/sys/class/backlight". so brightness at 100% at every boot..
i am trying to fix it but no progress, can't find any info on what creates the nvidia_0 device in backlight sys dir..
Any Help appreciated..
