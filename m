From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qtwebkit: Mark known vulnerable
Date: Sat, 19 Nov 2022 18:32:17 +0000
Message-ID: <201028.c1320942035@nixpkgs.nixlore.dev>
In-Reply-To: <201028@nixpkgs.nixlore.dev>
References: <201028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201028#issuecomment-1320942035
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Graphical installer
```nix
    # Needed for calamares QML module packagechooserq
    libsForQt5.full
```
(I checked that by dropping this line we get the ISOs back.)
