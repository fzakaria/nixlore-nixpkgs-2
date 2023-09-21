From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgrok: 1.3.4 -> 1.4.0
Date: Thu, 21 Sep 2023 12:06:34 +0000
Message-ID: <250809.c1729437338@nixpkgs.nixlore.dev>
In-Reply-To: <250809@nixpkgs.nixlore.dev>
References: <250809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250809#issuecomment-1729437338
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[the javascript section](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/javascript.section.md#javascript-packages-inside-nixpkgs-javascript-packages-nixpkgs) says 
> As a rule of thumb, the package set should only provide end user software packages, such as command-line utilities.

This is not the case here, as the npm deps are used for building frontend code, so i don't think thats the right place for that.

I tried to use node2nix, but that generates about 5k lines of nix code, so there's not really a difference to the npm lockfile.
