From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: fix cudaGencode when cudaForwardCompat is true (closes #215436)
Date: Sun, 12 Feb 2023 02:18:15 +0000
Message-ID: <215552.c1426923988@nixpkgs.nixlore.dev>
In-Reply-To: <215552@nixpkgs.nixlore.dev>
References: <215552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215552#issuecomment-1426923988
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that this fix allows NCCL to build when using `cudaFlags`: #215549.
