From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qtwebkit marked as insecure causes nixos-unstable to fail evaluation for dbus
Date: Sat, 26 Nov 2022 21:01:01 +0000
Message-ID: <203111.c1328113722@nixpkgs.nixlore.dev>
In-Reply-To: <203111@nixpkgs.nixlore.dev>
References: <203111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/203111#issuecomment-1328113722
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>      … while evaluating the attribute 'passAsFile' of the derivation 'qt-full-5.15.7'

From the trace it seems to be that somewhere you add `qt5Full` to your system packages. `qt5Full` isn't referenced in Nixpkgs from anywhere other than `hsqml`.
