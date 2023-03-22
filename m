From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hostapd: rewrite to support multi-AP, WiFi 6, password from file, and more
Date: Wed, 22 Mar 2023 13:54:30 +0000
Message-ID: <222536.rc1144853101@nixpkgs.nixlore.dev>
In-Reply-To: <222536.patch.0a85190a977f@nixpkgs.nixlore.dev>
References: <222536@nixpkgs.nixlore.dev> <222536.patch.0a85190a977f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222536#discussion_r1144853101
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/wpa_supplicant/default.nix b/pkgs/os-specific/linux/wpa_supplicant/default.nix

I'm not sure the way we track these is useful, given that they are part of the upstream config. Ideally we should only maintain the diff we want to keep to the upstream.
