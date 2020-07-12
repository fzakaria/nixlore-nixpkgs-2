From: "ktor" <ktor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] timeular: init at 3.4.1
Date: Sun, 12 Jul 2020 10:49:03 +0000
Message-ID: <92286.c657205366@nixpkgs.nixlore.dev>
In-Reply-To: <92286@nixpkgs.nixlore.dev>
References: <92286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92286#issuecomment-657205366
X-GitHub-Login: ktor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hi @tilpner, I've applied your advice. Everything runs smoothly! Thank you!

Do you have an idea how could I make `wrapType2` function to use/reuse desktop file and icons that are already packaged within the appImage format?

```
'squashfs-root/timeular.desktop' -> '/nix/store/washyzh5mnwjmw6d3sakpb974jl8c8z4-timeular-3.1.1-extracted/timeular.desktop'
'squashfs-root/usr/share/icons' -> '/nix/store/washyzh5mnwjmw6d3sakpb974jl8c8z4-timeular-3.1.1-extracted/usr/share/icons'
'squashfs-root/usr/share/icons/hicolor' -> '/nix/store/washyzh5mnwjmw6d3sakpb974jl8c8z4-timeular-3.1.1-extracted/usr/share/icons/hicolor'
'squashfs-root/usr/share/icons/hicolor/128x128' -> '/nix/store/washyzh5mnwjmw6d3sakpb974jl8c8z4-timeular-3.1.1-extracted/usr/share/icons/hicolor/128x128'
```
