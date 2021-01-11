From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/plasma5: add kwinPackage option and kwin-lowlatency package
Date: Mon, 11 Jan 2021 16:36:41 +0000
Message-ID: <108987.c758072958@nixpkgs.nixlore.dev>
In-Reply-To: <108987@nixpkgs.nixlore.dev>
References: <108987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108987#issuecomment-758072958
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> kwin-lowlatency is fairly popular, but recent changes to KWin might make it obsolete soon (or not, I have no idea).

Never heard of it before, but then again, I don't look for it either so I am not doubting it is not used.

Given how simple it is to apply the patch I think that is exactly what users that are interested in should do; override the attribute and apply the patch. No need for the module option. I think this is too much of a niche.
