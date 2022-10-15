From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] libavif: add libyuv to dependencies on Linux
Date: Sat, 15 Oct 2022 18:12:00 +0000
Message-ID: <196108.c1279798344@nixpkgs.nixlore.dev>
In-Reply-To: <196108@nixpkgs.nixlore.dev>
References: <196108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196108#issuecomment-1279798344
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Incidentally for things like this I would have preferred doing this as an "optional feature", making the package take the additional argument `enableLibyuv ? stdenv.isLinux` which would allow this to be switched on and off when overriding.

Either way, optionality is probably not needed once #196172 is in.
