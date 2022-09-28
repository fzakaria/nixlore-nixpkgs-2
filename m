From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/please: init module
Date: Wed, 28 Sep 2022 21:53:35 +0000
Message-ID: <192671.c1261503306@nixpkgs.nixlore.dev>
In-Reply-To: <192671@nixpkgs.nixlore.dev>
References: <192671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192671#issuecomment-1261503306
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've managed to make it work only with `please $(which <command>)`. Using just plain `please <command>` does not work for some reason. Not sure why is this the case even when `rule = ".*"` is specified. Gonna need some help with that.
