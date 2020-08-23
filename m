From: "OmnipotentEntity" <OmnipotentEntity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] katago: 1.5.0 -> 1.6.0
Date: Sun, 23 Aug 2020 21:04:32 +0000
Message-ID: <96121.c678824803@nixpkgs.nixlore.dev>
In-Reply-To: <96121@nixpkgs.nixlore.dev>
References: <96121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96121#issuecomment-678824803
X-GitHub-Login: OmnipotentEntity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have not been able to successfully test the useAVX2 options.  While it compiles fine, my computer does not support AVX2 instructions, so I simply get an illegal hardware instruction error.  I left in the option in case users want to fiddle with the toggle, because it's exposed via CMake specifically to make Eigen less slow in the CPU only version.
