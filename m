From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 85: kmplayer-0.12.0b: 2 advisories [7.8]
Date: Sat, 07 Jan 2023 08:18:35 +0000
Message-ID: <90833.c1374413636@nixpkgs.nixlore.dev>
In-Reply-To: <90833@nixpkgs.nixlore.dev>
References: <90833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90833#issuecomment-1374413636
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe these are false positives. The linked CVEs mention KMPlayer version `2018.12.24.14` and `4.2.2.15`. These versions exist for this [KMPlayer][1], but the one packaged in NixOS is [KDE Media Player (KMPlayer)][2], and the latest version is `0.12.0b`.

[1]: https://www.kmplayer.com/home
[2]: https://kmplayer.kde.org/
