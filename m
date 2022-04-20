From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Fix python3Packages.jaxlibWithCuda
Date: Wed, 20 Apr 2022 19:42:49 +0000
Message-ID: <169279.c1104389474@nixpkgs.nixlore.dev>
In-Reply-To: <169279@nixpkgs.nixlore.dev>
References: <169279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169279#issuecomment-1104389474
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oh yeah I saw that. Seems like the solution for the time being is "just use gcc10" :/

No, I think it means that we should pin `gcc10` for `cudaPackages_11_{4,5}` and `gcc11` for `cudaPackages_11_6` and try to up the defaults to `cudaPackages = cudaPackages_11 = cudaPackages_11_6`. It's time!
