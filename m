From: "NoelGisler" <NoelGisler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] packaged Udev Rules for Steam-Devices Gaming Controllers in a NixPkg
Date: Tue, 31 Jan 2023 16:53:24 +0000
Message-ID: <213801.c1410734657@nixpkgs.nixlore.dev>
In-Reply-To: <213801@nixpkgs.nixlore.dev>
References: <213801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213801#issuecomment-1410734657
X-GitHub-Login: NoelGisler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Artturin yes, i know, but i wanted to package it as a standalone for Cemu, Ryujinx, Flatpak Steam etc etc

mainly for the flatpak version of steam and not have to install a second steam client onto my computer, but like i said, it is also being used by ryujinx and probably others.

you then would put it into services.udev.packages to enable them, no?
