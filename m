From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: add --specialisation to nixos-rebuild
Date: Sun, 25 Dec 2022 09:46:21 +0000
Message-ID: <207466.c1364653914@nixpkgs.nixlore.dev>
In-Reply-To: <207466@nixpkgs.nixlore.dev>
References: <207466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207466#issuecomment-1364653914
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> but I've failed to understand the magic that makes them work

I *think* the magic you're looking for is `installation-device.nix`? That should at least take care of channels.

https://github.com/NixOS/nixpkgs/blob/ead8d4e9a04a6c821ff0d4b893745ffa6cb74bbe/nixos/tests/installer.nix#L286-L287
