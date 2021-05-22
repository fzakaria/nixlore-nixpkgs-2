From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/cinnamon: add cinnamon-translations to systemPackages
Date: Sat, 22 May 2021 22:23:52 +0000
Message-ID: <124056.c846470822@nixpkgs.nixlore.dev>
In-Reply-To: <124056@nixpkgs.nixlore.dev>
References: <124056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124056#issuecomment-846470822
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect the reason adding it to `systemPackages` is not sufficient for some apps is that they are started as systemd services that do not have `/run/current-system/sw/share` in `XDG_DATA_DIRS`.
