From: "LostAttractor" <LostAttractor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Icons in Telegram Desktop pixelated when using display scaling in KDE
Date: Tue, 31 Oct 2023 04:07:21 +0000
Message-ID: <239814.c1786408115@nixpkgs.nixlore.dev>
In-Reply-To: <239814@nixpkgs.nixlore.dev>
References: <239814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239814#issuecomment-1786408115
X-GitHub-Login: LostAttractor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same issues when using Gnome with Wayland when enabling `Enable precise High DPI scaling` in Telegram's Experimental settings.
![图片](https://github.com/NixOS/nixpkgs/assets/46527539/34ad6806-4e99-4cc4-97b2-c5688b1665d0)
If you don't turn this option on, telegram seems to downsample after rendering at an integer multiple, which can lead to a certain degree of blurring.
If this option is not turned on, telegram will show that it is displaying at 200% interface scale and display correctly at the scale factor set by my display (150%).
![图片](https://github.com/NixOS/nixpkgs/assets/46527539/e642b8a8-223d-4d1a-b968-f23d27a4a6bc)
After turning this option on, telegram will show that it is scaled to the scaling factor of my display and the text is noticeably clearer.
So I guess this option is turned on whether to set the fractional scale factor or use downsampling.
