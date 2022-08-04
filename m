From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Automatically mark packages broken
Date: Thu, 04 Aug 2022 18:42:08 +0000
Message-ID: <185049.c1205633690@nixpkgs.nixlore.dev>
In-Reply-To: <185049@nixpkgs.nixlore.dev>
References: <185049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185049#issuecomment-1205633690
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh yeah that could work! It might be a bit awkward for pygls though because it builds on Linux, but I guess we could just use something like `hydraPlatforms = lib.subtractLists lib.platforms.darwin platforms;`, or maybe introduce something like `hydraBroken = stdenv.isDarwin`.
