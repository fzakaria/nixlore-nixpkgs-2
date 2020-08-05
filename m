From: "pstn" <pstn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: elementary-files fails to build blocking nixos-20.03 (through pantheon nixos vm test)
Date: Wed, 05 Aug 2020 10:21:44 +0000
Message-ID: <94707.c669112037@nixpkgs.nixlore.dev>
In-Reply-To: <94707@nixpkgs.nixlore.dev>
References: <94707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94707#issuecomment-669112037
X-GitHub-Login: pstn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be an issue with vala. I applied [`9220264`](https://github.com/NixOS/nixpkgs/commit/9220264fbc48b83fb1d99eea676cef24dd91212f), [`943c870`](https://github.com/NixOS/nixpkgs/commit/943c870092be7a539b0478ac5f021e6bec9dd913) and [`519606e`](https://github.com/NixOS/nixpkgs/commit/519606eb119aa38845ba1c10bd0a225a4a343d00) (vala updates and switching vala default to `0.48` on `release-20.03` and was able to build `elementary-files`. I don't know what thet prodecure is though. Changing the  default vala version doesn't seem to be right for stable.
