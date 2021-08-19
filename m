From: "johnrichardrinehart" <johnrichardrinehart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wpa_supplicant service fails at boot, but starts fine after boot (with systemctl start wpa_supplicant)
Date: Thu, 19 Aug 2021 12:09:03 +0000
Message-ID: <101963.c901861339@nixpkgs.nixlore.dev>
In-Reply-To: <101963@nixpkgs.nixlore.dev>
References: <101963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101963#issuecomment-901861339
X-GitHub-Login: johnrichardrinehart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rnhmjoj You saved me: https://github.com/johnrichardrinehart/nix/commit/ff35906d7611236cee991b92fd547a889cc31e9f . I use that `flake` output for ephemeral OS instances on a flash drive. Before pinning to `nixos-unstable` I was having the problem described here. Now, everything works.

Thanks a lot!
