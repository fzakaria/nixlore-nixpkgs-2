From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] p11-kit: build with meson
Date: Sat, 22 Jul 2023 12:23:50 +0000
Message-ID: <244633.rc1271290451@nixpkgs.nixlore.dev>
In-Reply-To: <244633.rc1271044057@nixpkgs.nixlore.dev>
References: <244633@nixpkgs.nixlore.dev> <244633.rc1271044057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244633#discussion_r1271290451
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/p11-kit/default.nix b/pkgs/development/libraries/p11-kit/default.nix

`$out/share/p11-kit/modules` seems empty, I assume `/etc/pkcs11/modules` might be the intended path?
