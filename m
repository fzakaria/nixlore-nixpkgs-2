From: "0x241F31" <0x241F31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] xmrig-cuda: init at 6.17.0; add CUDA options to xmrig
Date: Fri, 07 Apr 2023 03:02:55 +0000
Message-ID: <224848.c1499881587@nixpkgs.nixlore.dev>
In-Reply-To: <224848@nixpkgs.nixlore.dev>
References: <224848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224848#issuecomment-1499881587
X-GitHub-Login: 0x241F31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think you'll have to look into `xmrig` which loads this plug-in. Did you rebuild `xmrig` with `WITH_NVML` and `WITH_CUDA` set?

I don't think there is a difference, as I see by [CMakeLists.txt](https://github.com/xmrig/xmrig/blob/master/CMakeLists.txt) this flags are ON by default
