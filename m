From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Qt5 spring cleaning
Date: Sat, 14 Jan 2023 20:04:02 +0000
Message-ID: <210062.c1382903868@nixpkgs.nixlore.dev>
In-Reply-To: <210062@nixpkgs.nixlore.dev>
References: <210062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210062#issuecomment-1382903868
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I _suspect_ this broke `wireshark` on macos x86_64 (which coincidentally doesn't use `libsForQt5.callPackage`), but have no way to prove it without a massive rebuild.

Switching it to SDK 11 doesn't fix it.
