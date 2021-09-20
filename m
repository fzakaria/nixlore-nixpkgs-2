From: "edrex" <edrex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.wireless and services.hostapd should conflict?
Date: Mon, 20 Sep 2021 19:29:10 +0000
Message-ID: <137221.c923222924@nixpkgs.nixlore.dev>
In-Reply-To: <137221@nixpkgs.nixlore.dev>
References: <137221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137221#issuecomment-923222924
X-GitHub-Login: edrex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

iwd conflicts with wpa_supplicant: https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/services/networking/iwd.nix#L34-L39
