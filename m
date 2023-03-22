From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.torch: 1.13.1 -> 2.0.0
Date: Wed, 22 Mar 2023 13:38:25 +0000
Message-ID: <222273.c1479583074@nixpkgs.nixlore.dev>
In-Reply-To: <222273@nixpkgs.nixlore.dev>
References: <222273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222273#issuecomment-1479583074
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I forgot to rename `pytorch-triton-rocm<2.1,>=2.0.0` into simple `triton`.
Also, I see some `GLIBCXX_3.4.30` again: ```ImportError: /nix/store/yiflcg7zmirny3654g8l8f85sz958gqk-gcc-11.3.0-lib/lib64/libstdc++.so.6: version `GLIBCXX_3.4.30' not found (required by /nix/store/9akbpvs52j2b257fi4hhs3bha020b698-opencv-4.7.0/lib/libopencv_gapi.so.407)```. Not sure it was there before, so maybe I need to build openai with `cudaPackages.backendStdenv`...
