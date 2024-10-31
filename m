From: "unclechu" <unclechu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nheko: add identicons support
Date: Thu, 31 Oct 2024 16:09:25 +0000
Message-ID: <150487.c2450266354@nixpkgs.nixlore.dev>
In-Reply-To: <150487@nixpkgs.nixlore.dev>
References: <150487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150487#issuecomment-2450266354
X-GitHub-Login: unclechu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar 

> qt-jdenticon is meant for qt5, and nheko is built with qt6. Closing.

It works for me on Nheko build for Qt6. Here is a demonstration:

https://github.com/unclechu/nixos-config/blob/1fcdb7e65cb21e523c81adc5c6d5cbea947a6cd5/apps/nheko/default.nix#L28-L59

https://github.com/unclechu/nixos-config/blob/1fcdb7e65cb21e523c81adc5c6d5cbea947a6cd5/apps/nheko/default.nix#L73-L76

It works both for Qt5 and Qt6 just fine.
