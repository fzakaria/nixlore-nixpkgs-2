From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hdf5: switch to cmake build
Date: Tue, 12 Sep 2023 11:47:01 +0000
Message-ID: <254028.c1715571630@nixpkgs.nixlore.dev>
In-Reply-To: <254028@nixpkgs.nixlore.dev>
References: <254028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254028#issuecomment-1715571630
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixpkgs-review` look much better with @r-burns suggested change. There is still a bunch of packages failing but none of them in configuration phase. Those failing, failed mostly with API and linking errors unrelated to HDF5, Python modules that depend on multiple versions of the same package, packages that don't have sources available or Cuda failures. Here is the full list of all failing packages: 
[failedPackages.txt](https://github.com/NixOS/nixpkgs/files/12586005/failedPackages.txt)

Also I guess this better targets `staging` @markuskowa ?
