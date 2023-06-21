From: "lasers" <lasers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ryujinx: SDL motion input doesn't work
Date: Wed, 21 Jun 2023 15:07:01 +0000
Message-ID: <230927.c1601016909@nixpkgs.nixlore.dev>
In-Reply-To: <230927@nixpkgs.nixlore.dev>
References: <230927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230927#issuecomment-1601016909
X-GitHub-Login: lasers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With joycond running too? Now I recall I used `hid-nintendo` in the past... and somebody wrote on wiki saying
>NOTE: Dolphin has been combining the IMU device with the "regular" device for my Switch controllers so there is no need to change the to the IMU device (it also doesn't show up anymore). 

https://wiki.dolphin-emu.org/index.php?title=Motion_evdev ... but I did see `evdev/0/Nintendo Switch Pro Controller IMU` here.... just without `evdev/0/Nintendo Switch Pro Controller`. Enabling SDL did bring the controller in existence for brief time. Not able to map it yet... nor getting motion input working... yet... because it disappears between app restarts.
