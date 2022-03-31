From: "pranaysashank" <pranaysashank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghcWithPackages environment doesn't build with integer-simple
Date: Thu, 31 Mar 2022 06:48:03 +0000
Message-ID: <153319.c1084162041@nixpkgs.nixlore.dev>
In-Reply-To: <153319@nixpkgs.nixlore.dev>
References: <153319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153319#issuecomment-1084162041
X-GitHub-Login: pranaysashank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had the same issue, but with musl and integer-gmp instead. So it's similar to what is described above except `ghc-integer-simple-8.10.7` is replaced with `ghc-musl-8.10.7`. I worked around this by changing the derivation to not add a variant suffix.
