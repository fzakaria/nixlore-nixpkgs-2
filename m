From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Qt5 spring cleaning
Date: Thu, 12 Jan 2023 08:48:17 +0000
Message-ID: <210062.c1379991876@nixpkgs.nixlore.dev>
In-Reply-To: <210062@nixpkgs.nixlore.dev>
References: <210062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210062#issuecomment-1379991876
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@K900

https://github.com/NixOS/nixpkgs/blob/251474b8cd83dc7ca2c8120fffdc9a964cb62292/pkgs/development/libraries/qt-5/modules/qtbase.nix#L121-L126

These lines can be safely removed, e.g. it builds successfully without them. I think they are leftovers from earlier qt versions.
