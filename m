From: "0x241F31" <0x241F31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] xmrig-cuda: init at 6.17.0; add CUDA options to xmrig
Date: Fri, 07 Apr 2023 06:26:23 +0000
Message-ID: <224848.c1499983181@nixpkgs.nixlore.dev>
In-Reply-To: <224848@nixpkgs.nixlore.dev>
References: <224848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224848#issuecomment-1499983181
X-GitHub-Login: 0x241F31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried `patchelf --add-rpath "${cudaPackages.cuda_nvrtc}/lib" xmrig` for xmrig binary, getting an error: `/nix/store/ki4wrbxdahh2mpnzfjh94ias0v2axily-xmrig-6.19.2/bin/xmrig: error: symbol lookup error: undefined symbol: , version  (fatal)`
