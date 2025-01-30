From: "yshui" <yshui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking] ROCm packages
Date: Thu, 30 Jan 2025 04:44:55 +0000
Message-ID: <197885.c2623508623@nixpkgs.nixlore.dev>
In-Reply-To: <197885@nixpkgs.nixlore.dev>
References: <197885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197885#issuecomment-2623508623
X-GitHub-Login: yshui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hi, can we have `gpuTargets` be globally overridable? currently i have to override the rocm packages one-by-one.

you can do that with `cudaPackages` by changing `cudaFlags.cudaCapabilities`, so maybe we can have something similar here as well.

edit: `rocprofiler` has `gpuTargets ? clr.gpuTarget`, maybe just do the same for everything?
