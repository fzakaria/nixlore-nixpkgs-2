From: "yuuyins" <yuuyins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: davinci-resolve: .desktop file missing
Date: Fri, 15 Apr 2022 14:23:31 +0000
Message-ID: <166900.c1100139426@nixpkgs.nixlore.dev>
In-Reply-To: <166900@nixpkgs.nixlore.dev>
References: <166900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166900#issuecomment-1100139426
X-GitHub-Login: yuuyins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

try
```
postInstall = ''
install -Dm644 share/DaVinciResolve.desktop $out/share/applications/
install -Dm644 share/DaVinciControlPanelsSetup.desktop $out/share/applications/
install -Dm644 share/DaVinciResolveInstaller.desktop $out/share/applications/
install -Dm644 share/DaVinciResolveCaptureLogs.desktop $out/share/applications/
install -Dm644 share/blackmagicraw-player.desktop $out/share/applications/
'';
```

ref https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=davinci-resolve
