From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] arrow-cpp: 9.0.1 -> 11.0.0
Date: Fri, 10 Feb 2023 07:43:28 +0000
Message-ID: <213324.c1425329143@nixpkgs.nixlore.dev>
In-Reply-To: <213324@nixpkgs.nixlore.dev>
References: <213324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213324#issuecomment-1425329143
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`tifffile` needs `dask` for tests only. We can remove that input and the test scaffold will automatically skip the affected tests. I just verified that this change is enough to fix the build.

Should we do this in general, only for the affected platform, or is it a bad idea?
