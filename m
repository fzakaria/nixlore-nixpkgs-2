From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openimagedenoise: fix cmake tbb discovery
Date: Fri, 17 Feb 2023 20:14:28 +0000
Message-ID: <216853.c1435212384@nixpkgs.nixlore.dev>
In-Reply-To: <216853@nixpkgs.nixlore.dev>
References: <216853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216853#issuecomment-1435212384
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some reason i used `TBB_ROOT_DIR` instead of `TBB_ROOT`.

https://github.com/OpenImageDenoise/oidn/blob/11872d99de4f57786e16ae687945e2b0bc74cb1e/cmake/FindTBB.cmake#L23
