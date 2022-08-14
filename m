From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qt6.qtbase: Could not find qmake spec 'linux-g++'
Date: Sun, 14 Aug 2022 15:41:37 +0000
Message-ID: <186599.c1214403055@nixpkgs.nixlore.dev>
In-Reply-To: <186599@nixpkgs.nixlore.dev>
References: <186599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/186599#issuecomment-1214403055
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried suggested fix:

```
# ls /nix/store/fisg6zqjk144igbf8lcrkn2mhfc9xvi7-qtbase-6.3.1-dev/mkspecs/linux-g++
qmake.conf  qplatformdefs.h
```

Files now present, still seeing `python3.10-PyQt6>   Could not find qmake spec 'linux-g++'.`
