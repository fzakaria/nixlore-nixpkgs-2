From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/stage-1: create /dev/std{in,out,err} symlinks
Date: Wed, 11 Nov 2020 20:43:14 +0000
Message-ID: <102938.c725651220@nixpkgs.nixlore.dev>
In-Reply-To: <102938@nixpkgs.nixlore.dev>
References: <102938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102938#issuecomment-725651220
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cruegge nice find! I hope we can avoid using all this, once we moved to systemd-in-initrd.

Do you have an idea which activation script was causing this, so I can test this?
