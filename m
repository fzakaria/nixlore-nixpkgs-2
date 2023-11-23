From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.{torch,torch-bin}: 2.0.1 -> 2.1.1
Date: Thu, 23 Nov 2023 05:26:48 +0000
Message-ID: <259068.c1823836793@nixpkgs.nixlore.dev>
In-Reply-To: <259068@nixpkgs.nixlore.dev>
References: <259068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259068#issuecomment-1823836793
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GaetanLepage take a look at the changes I made in https://github.com/ConnorBaker/nixpkgs/commit/6d8c6ac313ec6327a0477238703a0f160fcec445.

In particular, the modifications to the Python script so that it passes along two environment variables we populate and which would normally be handled by our CUDA CMake setup hook. I was able to build and run PyTorch with that.

I wasn't able to get `torch.compile` working, but I don't feel that should be a blocker for this PR as it is right now.
