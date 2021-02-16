From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytorch: add compute capabilities for CUDA 11
Date: Tue, 16 Feb 2021 07:23:23 +0000
Message-ID: <113207.c779641911@nixpkgs.nixlore.dev>
In-Reply-To: <113207@nixpkgs.nixlore.dev>
References: <113207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113207#issuecomment-779641911
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Perhaps worse, I don't have my own binary cache configured (and the builders are ephemeral), so the fact that hydra doesn't build CUDA stuff means that my builder has to build quite a bit (currently I'm ssh'd in and it's working on nccl-2.7.8-1-cuda-10.2) even though you only changed pytorch. I know you've been working on a public binary cache for CUDA/HPC stuff (I think I remember this from discourse?), so perhaps when that's up I could plug r-rmcgibbo into that.

Can you forward that to me when you have it?
