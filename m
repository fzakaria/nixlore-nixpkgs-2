From: "micmalti" <micmalti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fcitx5: Incorrect tray icons
Date: Thu, 09 Nov 2023 23:28:29 +0000
Message-ID: <251316.c1804839487@nixpkgs.nixlore.dev>
In-Reply-To: <251316@nixpkgs.nixlore.dev>
References: <251316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/251316#issuecomment-1804839487
X-GitHub-Login: micmalti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm experiencing somewhat of a similar issue on Manjaro with Plasma 5.27.8, except that instead of a missing icon, I'm getting this whenever I switch to Chinese Pinyin:
![Screenshot_20231110_000843](https://github.com/NixOS/nixpkgs/assets/31540652/df23fe61-96dd-4d3e-b318-98c81ebf3f2c)

At first, I thought it was just the config file referencing the wrong icon (`fcitx-pinyin`), but when I looked at all the icons on my system with that name, they were all different (showing the correct icon).
