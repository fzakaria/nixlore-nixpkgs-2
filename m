From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] p11-kit: build with meson
Date: Fri, 21 Jul 2023 20:01:18 +0000
Message-ID: <244633.rc1271044057@nixpkgs.nixlore.dev>
In-Reply-To: <244633.patch.3ca33e5ef4f8@nixpkgs.nixlore.dev>
References: <244633@nixpkgs.nixlore.dev> <244633.patch.3ca33e5ef4f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244633#discussion_r1271044057
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/p11-kit/default.nix b/pkgs/development/libraries/p11-kit/default.nix

`p11_system_config_modules` in pkg-config file changed `$out/share/p11-kit/modules` `/etc/pkcs11/modules`, not sure if it is an issue.
