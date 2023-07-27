From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] WIP: python3Packages.torch: migrate to setupCudaHook
Date: Thu, 27 Jul 2023 02:32:29 +0000
Message-ID: <245516.c1652823193@nixpkgs.nixlore.dev>
In-Reply-To: <245516@nixpkgs.nixlore.dev>
References: <245516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245516#issuecomment-1652823193
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think a lot of these are new failures on master due to `python311Packages.tensorboard` having been enabled (maybe should have targeted `staging`).   `python310Packages.torchvision` is probably the most concerning one (failing with CUDA-related errors).
