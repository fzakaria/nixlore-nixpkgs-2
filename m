From: "fadenb" <fadenb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-wayland: fix ScreenCast #106812
Date: Sun, 20 Dec 2020 23:59:12 +0000
Message-ID: <106815.c748690790@nixpkgs.nixlore.dev>
In-Reply-To: <106815@nixpkgs.nixlore.dev>
References: <106815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106815#issuecomment-748690790
X-GitHub-Login: fadenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I applied the PR on top of current release-20.09 but am unable to get it working with the linked Mozilla test page.
It behaves the same as described in https://github.com/NixOS/nixpkgs/pull/106815#issuecomment-746722761 .

I am not using home-manager but have `firefox-wayland` installed system wide via `environment.systemPackages`.
`services.pipewire.enable = true;` + the xdg portal settings are the same as @mweinelt.

Am I missing something or does this perhaps depend on something in unstable or nixpkgs-wayland?
