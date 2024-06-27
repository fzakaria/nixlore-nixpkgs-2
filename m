From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hardware/intel: add opencl option
Date: Thu, 27 Jun 2024 07:13:14 +0000
Message-ID: <219657.c2193962595@nixpkgs.nixlore.dev>
In-Reply-To: <219657@nixpkgs.nixlore.dev>
References: <219657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219657#issuecomment-2193962595
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> LGTM, but this probably is too minimal to have its own module
> 
> I agree with [NixOS/nixos-hardware#992 (comment)](https://github.com/NixOS/nixos-hardware/issues/992#issuecomment-2180265087) and I feel like small modules like this can be merged into a big and general intel module.

If we would make a cut and ignore anything older than broadwell, this could probably just be part of an igpu module instead? I am not sure how relevant opencl was in previous generations... 
Because ideally we could separate somehow CPU/iGPU because there are enough Intel server cpus out there that do not have a integrated GPU.
