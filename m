From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: harmonia
Date: Tue, 18 Oct 2022 19:35:27 +0000
Message-ID: <196634.c1282908122@nixpkgs.nixlore.dev>
In-Reply-To: <196634@nixpkgs.nixlore.dev>
References: <196634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196634#issuecomment-1282908122
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I no longer request this package because I figured out that my nix-serve-ng issue was not caused by nix-serve-ng but rather nix-serve's `DynamicUser` in combination with `nix.settings.allowed-users = [ "nix-serve" ];` instead of the correct `nix.settings.allowed-users = [ "@nix-serve" ];` https://gist.github.com/ivan/25faf249a5d2efa61332dd1df26eed34?permalink_comment_id=4340240#gistcomment-4340240
