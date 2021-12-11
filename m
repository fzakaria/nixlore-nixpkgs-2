From: "lunik1" <lunik1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/unifi: add deprecation warning for openPorts
Date: Sat, 11 Dec 2021 13:59:06 +0000
Message-ID: <150248.c991653513@nixpkgs.nixlore.dev>
In-Reply-To: <150248@nixpkgs.nixlore.dev>
References: <150248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150248#issuecomment-991653513
X-GitHub-Login: lunik1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's a little clear to explicitly say `false` will be the new default, something like

> The current services.unifi.openPorts = true default is deprecated and will change to false in 22.11. Set it explicitly to silence this warning.

LGTM otherwise.
