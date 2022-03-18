From: "dylex" <dylex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: can't build mime-types in stable 21.11
Date: Fri, 18 Mar 2022 15:29:31 +0000
Message-ID: <164680.c1072522099@nixpkgs.nixlore.dev>
In-Reply-To: <164680@nixpkgs.nixlore.dev>
References: <164680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/164680#issuecomment-1072522099
X-GitHub-Login: dylex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW I found the file at https://oss.neverware.com/app-misc/mime-types/mime-types-9.tar.bz2 and just substituting this URL works with the same hash, so it sholud be right (though who knows how long it will stay around). (nix-prefetch-url won't work on this again because of the postFetch.)
