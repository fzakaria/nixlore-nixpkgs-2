From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Anki-bin: fatal runtime error when start with `QT_QPA_PLATFORMTHEME=qt5ct`
Date: Thu, 03 Aug 2023 14:44:09 +0000
Message-ID: <246960.c1664124185@nixpkgs.nixlore.dev>
In-Reply-To: <246960@nixpkgs.nixlore.dev>
References: <246960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/246960#issuecomment-1664124185
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to reproduce this with Kvantum though. (dang why am I the maintainer there too :sweat_smile:)

So if you have `qt6Packages.qtstyleplugin-kvantum` and use that as your style in qt6ct, it will cause this stack overflow. I am wondering if this is limited to Anki or if other apps are affected too
