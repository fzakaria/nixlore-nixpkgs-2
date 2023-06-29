From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Update JAX
Date: Thu, 29 Jun 2023 07:24:47 +0000
Message-ID: <227145.c1612546858@nixpkgs.nixlore.dev>
In-Reply-To: <227145@nixpkgs.nixlore.dev>
References: <227145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227145#issuecomment-1612546858
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The approach taken in https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/torch/prefetch.sh is inferior IMO due to all the copy-pasta across both files. How would it help with multiple python versions?
> 
> Also IIUC the main blocker for this PR is tensorflow-datasets? Is increased python version support necessary to get this merged?

I agree, let's try to get this PR merged "as is" and do eventual enhancements in subsequent PRs.
tensorflow-datasets is indeed the main blocker.
