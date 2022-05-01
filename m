From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Why is GRUB enabled by default?
Date: Sun, 01 May 2022 13:46:27 +0000
Message-ID: <171133.c1114242919@nixpkgs.nixlore.dev>
In-Reply-To: <171133@nixpkgs.nixlore.dev>
References: <171133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171133#issuecomment-1114242919
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should probably have grub disabled by default with a hard ``false`` and have ``virtualisation/nixos-containers.nix`` instead manually force grub to be false if needed there.
