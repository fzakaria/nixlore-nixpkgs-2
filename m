From: "0x241F31" <0x241F31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] xmrig-cuda: init at 6.17.0; add CUDA options to xmrig
Date: Fri, 07 Apr 2023 07:50:31 +0000
Message-ID: <224848.c1500038216@nixpkgs.nixlore.dev>
In-Reply-To: <224848@nixpkgs.nixlore.dev>
References: <224848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224848#issuecomment-1500038216
X-GitHub-Login: 0x241F31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK so I was able to run it like this:
`LD_LIBRARY_PATH="/nix/store/1xiffg9sw6c3pmy79yx5f01hgd4ya8mk-cuda_nvrtc-11.7.50/lib:$LD_LIBRARY_PATH" xmrig ....`

What's next I don't know x)

There is a suggestion to do this: https://github.com/LuxCoreRender/BlendLuxCore/issues/535#issuecomment-668761654, but I'm not c/cpp programmer so don't know what is this.
