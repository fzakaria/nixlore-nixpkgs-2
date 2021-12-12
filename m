From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nheko: add WebP support
Date: Sun, 12 Dec 2021 15:23:40 +0000
Message-ID: <150437.c991917395@nixpkgs.nixlore.dev>
In-Reply-To: <150437@nixpkgs.nixlore.dev>
References: <150437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150437#issuecomment-991917395
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How did you find out this package is needed for this feature? The build log doesn't mention this as an optional dependency:

https://hydra.nixos.org/log/6mrbds63glakfhv2m2qr8i41hsz2g13q-nheko-0.9.0.drv . Speaking of optional dependencies, it seems https://github.com/Nheko-Reborn/qt-jdenticon is an optional dependency according to the releases notes.
