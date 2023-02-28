From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] cudaPackages: point nvcc at a compatible -ccbin
Date: Tue, 28 Feb 2023 22:42:20 +0000
Message-ID: <218265.c1449038425@nixpkgs.nixlore.dev>
In-Reply-To: <218265@nixpkgs.nixlore.dev>
References: <218265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218265#issuecomment-1449038425
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  when exactly should one use cudaPackages.(naming-is-hard)Stdenv in place of stdenv?
> @samuela 

Well, atm I think I made all of `cudaPackages` use that stdenv, because why would they have two different ones in the closure. Then I overrode tensorflow and torchvision because I remember them failing with the GLIBCXX error
