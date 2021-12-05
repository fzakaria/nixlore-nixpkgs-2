From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: A list of packages that grep for "python2"
Date: Sun, 05 Dec 2021 22:07:59 +0000
Message-ID: <148779.c986309140@nixpkgs.nixlore.dev>
In-Reply-To: <148779@nixpkgs.nixlore.dev>
References: <148779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148779#issuecomment-986309140
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- `flatpak-builder`: required for test of [this](https://github.com/flatpak/flatpak-builder/commit/006d9a19270416f7c57b7ba4220ef8ba306e8b94), test should be skipped if not present, possibly portable to Python 3
- `gimp`: migration in progress, the upcoming GIMP 3 will by Python 3 based https://github.com/NixOS/nixpkgs/pull/67576
- `inkscape`: false positive
- `libgnome-keyring`: long deprecated but might still be needed by stuff like Steam, but I do not see a Python dependency
- `nmap` porting in progress, moving slowly https://github.com/nmap/nmap/pull/2088
- `telepathy-idle` should be done, needs update https://github.com/TelepathyIM/telepathy-idle/commit/008cd4810ae8857f6527a1fc0923c8d06b21e68e
- `telepathy-logger` this one is probably dead, we might need to drop it alongside with Polari, these days mostly just the KDE parts of the Telepathy framework are maintained
- Missing from the list `neard`, migration in progress https://github.com/linux-nfc/neard/tree/mag/python3-ize https://github.com/linux-nfc/neard/issues/3, I can try to help upstream when I have time (in March?).
