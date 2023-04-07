From: "0x241F31" <0x241F31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] xmrig-cuda: init at 6.17.0; add CUDA options to xmrig
Date: Fri, 07 Apr 2023 04:26:11 +0000
Message-ID: <224848.c1499921055@nixpkgs.nixlore.dev>
In-Reply-To: <224848@nixpkgs.nixlore.dev>
References: <224848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224848#issuecomment-1499921055
X-GitHub-Login: 0x241F31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Log points error here:
` nvrtcResult result = nvrtcCreateProgram(&prog, source.c_str(), "KawPow.cu", 0, nullptr, nullptr);` at xmrig-cuda/src/KawPow/raven/CudaKawPow_gen.cpp
167 line

Maybe this CUDA program fails to find nvrtc dependency?
