From: "yipengsun" <yipengsun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: luaPackages.vicious: Missing Dependencies
Date: Thu, 10 Feb 2022 07:04:41 +0000
Message-ID: <158245.c1034564792@nixpkgs.nixlore.dev>
In-Reply-To: <158245@nixpkgs.nixlore.dev>
References: <158245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158245#issuecomment-1034564792
X-GitHub-Login: yipengsun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, I guess maybe I should say, `alsa-utils` ~~can be treated as~~ is an optional dependency that maybe default to true, and if someone doesn't need it, then he/she can disable that in an overlay.

@AmeerTaweel Is that a reasonable compromise?

Edit: Not _can be_, _is_
