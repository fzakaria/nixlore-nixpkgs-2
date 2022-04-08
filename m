From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qtbase no longer builds on x86_64-darwin with zlib 1.2.12
Date: Fri, 08 Apr 2022 12:58:16 +0000
Message-ID: <167708.c1092832636@nixpkgs.nixlore.dev>
In-Reply-To: <167708@nixpkgs.nixlore.dev>
References: <167708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167708#issuecomment-1092832636
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @vcunat I did the change and it's working nice, but some packages are not getting downloaded from the cache (till now zathura and llpp) and painfully they also fail while compiling locally no idea why, any pointer to what can I check??. I know this is not the place to ask this kind of questions but I don't know which is the correct one either.

There's no guarantee that everything in nixpkgs is working all the time, for zathura see [#https://github.com/NixOS/nixpkgs/issues/167700](https://github.com/NixOS/nixpkgs/issues/167700).
