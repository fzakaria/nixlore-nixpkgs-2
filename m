From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] WIP: python3Packages.torch: migrate to setupCudaHook
Date: Wed, 02 Aug 2023 11:33:16 +0000
Message-ID: <245516.c1662043943@nixpkgs.nixlore.dev>
In-Reply-To: <245516@nixpkgs.nixlore.dev>
References: <245516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245516#issuecomment-1662043943
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

RE: torchvision


Unbelievavble. This actually resulted in a WITH_CUDA=OFF build. The setup py even seems to ignore USE_CUDA=1. We really should invoke cmake directly
