From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudatoolkit: set cmake flag CUDA_HOST_COMPILER to gcc
Date: Sat, 23 Jan 2021 07:52:34 +0000
Message-ID: <109838.r574744887@nixpkgs.nixlore.dev>
In-Reply-To: <109838@nixpkgs.nixlore.dev>
References: <109838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109838#pullrequestreview-574744887
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know why this package is using clangStdenv but I don't think it's needed anymore - with the CUDA_HOST_COMPILER flag this seems too build with the default gcc 10 stdenv
