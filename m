From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Overriding user-agent used by fetchurl
Date: Thu, 11 Jun 2020 12:16:25 +0000
Message-ID: <90034.c642606396@nixpkgs.nixlore.dev>
In-Reply-To: <90034@nixpkgs.nixlore.dev>
References: <90034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90034#issuecomment-642606396
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure this can be worked around with the way fetchurl is currently implemented: https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/fetchurl/builder.sh#L20

This could be avoided with the help of structuredAttrs, but that work isn't complete yet.
