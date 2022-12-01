From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/gollum: add options for user and group of gollum process
Date: Thu, 01 Dec 2022 13:24:16 +0000
Message-ID: <203621.c1333766818@nixpkgs.nixlore.dev>
In-Reply-To: <203621@nixpkgs.nixlore.dev>
References: <203621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203621#issuecomment-1333766818
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it would be good to allocate static UID if you go this way: https://github.com/NixOS/nixpkgs/blob/08721b74cafca11ea82e641f19ed1889becaeb2e/nixos/modules/misc/ids.nix

Otherwise, do you think `DynamicUser` could work on that module (or irrelevant?)?
