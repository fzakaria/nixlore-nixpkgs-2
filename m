From: "karthanistyr" <karthanistyr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cross compiling rustc-1.60.0 fails (build on x86_64, target aarch64, QEMU)
Date: Sat, 30 Jul 2022 15:01:32 +0000
Message-ID: <183956.c1200199851@nixpkgs.nixlore.dev>
In-Reply-To: <183956@nixpkgs.nixlore.dev>
References: <183956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/183956#issuecomment-1200199851
X-GitHub-Login: karthanistyr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, I'll try now with unstable and then master if it fails again...
Any thought on why the cpp compiler would fail to include from stdlib though ? On a surface level the command looks fine (sets the cpp standard to C++14 where vector requires C++11) but I'm not skilled enough yet with nix to dig deeper
