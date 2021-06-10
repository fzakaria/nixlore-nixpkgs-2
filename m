From: "RohanHart" <RohanHart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: needs networkmanager to avoid crash for some users
Date: Thu, 10 Jun 2021 10:24:12 +0000
Message-ID: <126381.c858504273@nixpkgs.nixlore.dev>
In-Reply-To: <126381@nixpkgs.nixlore.dev>
References: <126381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126381#issuecomment-858504273
X-GitHub-Login: RohanHart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirming that my crash was fixed with ```(pkgs.steam.override { extraLibraries = pkgs: [ pkgs.networkmanager ]; })``` but not when merging https://github.com/NixOS/nixpkgs/pull/120829 with the libpipewire fix.
