From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] papermc: 1.20.1.83 -> 1.20.2.223
Date: Thu, 12 Oct 2023 23:15:12 +0000
Message-ID: <256981.c1760505952@nixpkgs.nixlore.dev>
In-Reply-To: <256981@nixpkgs.nixlore.dev>
References: <256981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256981#issuecomment-1760505952
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd say look for `stdenvNoCC.mkDerivation`.

There are of course non-standard ways to make something buildable, for example, passing `postFetch` and `meta` into `fetchzip`. I just don't like to make exceptions for these patterns that are extremely rare in nixpkgs.
