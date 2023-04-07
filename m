From: "0x241F31" <0x241F31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] xmrig-cuda: init at 6.17.0; add CUDA options to xmrig
Date: Fri, 07 Apr 2023 06:58:00 +0000
Message-ID: <224848.c1500001542@nixpkgs.nixlore.dev>
In-Reply-To: <224848@nixpkgs.nixlore.dev>
References: <224848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224848#issuecomment-1500001542
X-GitHub-Login: 0x241F31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe @SChernykh can help us make xmrig able to find `libnvrtc-builtins.so`?
tldr, we are building xmrig and xmrig-cuda, but there is a error when using with KawPow algorithm, see log: https://github.com/NixOS/nixpkgs/pull/224848#issuecomment-1498637058
