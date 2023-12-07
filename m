From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] cudaPackages: support multiple platforms
Date: Thu, 07 Dec 2023 20:47:51 +0000
Message-ID: <256324.c1846090237@nixpkgs.nixlore.dev>
In-Reply-To: <256324@nixpkgs.nixlore.dev>
References: <256324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256324#issuecomment-1846090237
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > It's CAFFE -- it doesn't have any maintainers and hasn't been updated in about six years https://github.com/BVLC/caffe.
> 
> But did you fix the eval?

I didn't think to because it's marked as broken if CUDA support is enabled. I'll make a followup PR to handle it.

EDIT: Tracked in #272761.
