From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] p11-kit: build with meson
Date: Sat, 22 Jul 2023 12:29:02 +0000
Message-ID: <244633.rc1271291012@nixpkgs.nixlore.dev>
In-Reply-To: <244633.rc1271044057@nixpkgs.nixlore.dev>
References: <244633@nixpkgs.nixlore.dev> <244633.rc1271044057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244633#discussion_r1271291012
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/p11-kit/default.nix b/pkgs/development/libraries/p11-kit/default.nix

The variable is reference in `meson.build` of `gcr`, but still not used else where https://github.com/GNOME/gcr/blob/c8d2e0f44bdb91b63ed04dedf7b272211dc46c6e/meson.build#L56
