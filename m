From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gcc: patches: reorganize and simplify
Date: Sat, 02 Sep 2023 23:32:13 +0000
Message-ID: <250496.c1703963848@nixpkgs.nixlore.dev>
In-Reply-To: <250496@nixpkgs.nixlore.dev>
References: <250496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250496#issuecomment-1703963848
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works on x86_64-linux 
`nix build -f . "gcc49.cc" "gcc6" "gcc7" "gcc8" "gcc9" "gcc10" "gcc11" "gcc12" "gcc13" "gnat" "gcc_multi" "gcc_debug" "gcc-arm-embedded"`
