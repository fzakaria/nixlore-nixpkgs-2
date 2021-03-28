From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] rocm: 4.0.1 -> 4.1.0
Date: Sun, 28 Mar 2021 20:43:25 +0000
Message-ID: <117450.c808956375@nixpkgs.nixlore.dev>
In-Reply-To: <117450@nixpkgs.nixlore.dev>
References: <117450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117450#issuecomment-808956375
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Wulfsta Thanks, I think everything is known for this release. The main thing is that when new releases come around, we want people to be able to run them at least once before we update nixpkgs.

I feel as though OpenCL will be fine since they’re using ROCm for that in every driver. But in the event that Polaris / gfx803 / RX580 totally loses support, we’d need to figure out something. I don’t know for certain, but I think the support issue on AMD’s side is mostly the specialized kernels for ML middleware that they don’t want to do for Polaris because it’s different enough from Vega and no HPC customers are using Polaris.
