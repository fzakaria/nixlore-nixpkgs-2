From: "aaronjanse" <aaronjanse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Applications linked against fontconfig 2.12 do not see fonts on nixos-unstable
Date: Fri, 16 Oct 2020 23:35:23 +0000
Message-ID: <94073.c710697226@nixpkgs.nixlore.dev>
In-Reply-To: <94073@nixpkgs.nixlore.dev>
References: <94073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94073#issuecomment-710697226
X-GitHub-Login: aaronjanse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We also need to decide if we consider this an issue that should be fixed in NixOS by generating a cache for old fontconfig too.

This would be very nice. It would restore the ability to run most packages from one version of NixOS on another version of NixOS, which is helpful when hacking on Nixpkgs using nixos-unstable while being able to temporarily pull packages from stable when unstable breaks.
