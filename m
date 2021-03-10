From: "wheelsandmetal" <wheelsandmetal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudatoolkit: set cmake flag CUDA_HOST_COMPILER to gcc
Date: Wed, 10 Mar 2021 20:34:01 +0000
Message-ID: <109838.c796056866@nixpkgs.nixlore.dev>
In-Reply-To: <109838@nixpkgs.nixlore.dev>
References: <109838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109838#issuecomment-796056866
X-GitHub-Login: wheelsandmetal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't know why this package is using clangStdenv

The reason for the change is https://github.com/NixOS/nixpkgs/pull/107239

Not sure if that can be reverted when this is merged?
