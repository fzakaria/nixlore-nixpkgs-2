From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: overhaul of how we package cuda packages
Date: Tue, 05 Apr 2022 19:55:27 +0000
Message-ID: <167016.r932400957@nixpkgs.nixlore.dev>
In-Reply-To: <167016@nixpkgs.nixlore.dev>
References: <167016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167016#pullrequestreview-932400957
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking good!
* I wasn't expecting us to migrate everyone over to use `cudaPackages` in this PR, but I'm not opposed to doing so as long as we can get it merged.
* I'm a bit confused how cudnn works under this new model. Will `cudaPackages.cudnn_8_3_2` and `cudaPackages.cudnn_8_1_1` exist simultaneously? Will versions incompatible with the parent CUDA version be marked as broken?
* After this PR is merged, I'm assuming the goal is to migrate everyone onto using the individual redist packages and away from `cudaPackages.cudatoolkit`?
