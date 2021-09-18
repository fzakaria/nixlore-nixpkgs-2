From: "edrex" <edrex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hostapd: workaround networkd timing issue to bring up wlan bridge correctly
Date: Sat, 18 Sep 2021 21:26:36 +0000
Message-ID: <138348.c922376145@nixpkgs.nixlore.dev>
In-Reply-To: <138348@nixpkgs.nixlore.dev>
References: <138348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138348#issuecomment-922376145
X-GitHub-Login: edrex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rnhmjoj i believe it does, see https://github.com/NixOS/nixpkgs/issues/30225, but there is another workaround by having hostapd join the wlan interface to the bridge (but this does't seem to work with networkd, see my comment there). My wireless gateway/bridge config, not using this PR: https://github.com/edrex/nixos-config/blob/master/hosts/whitecanyon/router.nix (subtly linked above too, seems like putting labels on link just obfuscates)
