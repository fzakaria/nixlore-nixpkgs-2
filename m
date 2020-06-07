From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium seems blurry since 81 -> 83 update
Date: Sun, 07 Jun 2020 09:58:09 +0000
Message-ID: <89512.c640188875@nixpkgs.nixlore.dev>
In-Reply-To: <89512@nixpkgs.nixlore.dev>
References: <89512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89512#issuecomment-640188875
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@8573 Interesting, with Chromium `83.0.4103.97` I have a `window.devicePixelRatio` of `1`. So this seems to depend on some other configuration as well. I use Wayland (Sway) with XWayland for Chromium. I do explicitly set the DPI to 96 which should be the default. Can you check that value on your setup (e.g. as described in the [Arch wiki](https://wiki.archlinux.org/index.php/Xorg#Display_size_and_DPI))? Maybe this is used to compute the value of `window.devicePixelRatio`.
