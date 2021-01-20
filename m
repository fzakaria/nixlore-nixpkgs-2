From: "holymonson" <holymonson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Impure nixos on other Linux distro
Date: Wed, 20 Jan 2021 16:36:04 +0000
Message-ID: <110105.c763769425@nixpkgs.nixlore.dev>
In-Reply-To: <110105@nixpkgs.nixlore.dev>
References: <110105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110105#issuecomment-763769425
X-GitHub-Login: holymonson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are you aware of https://github.com/nix-community/home-manager ?

Sadly home-manager is to control __user specific (non global) packages__, while here we still want nixos to control global packages, but just skip those fundamental skeleton to `/etc`.
