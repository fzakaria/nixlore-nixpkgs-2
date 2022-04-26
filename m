From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] colmap: fix for cuda11.6/gcc11
Date: Tue, 26 Apr 2022 19:18:02 +0000
Message-ID: <169623.c1110160363@nixpkgs.nixlore.dev>
In-Reply-To: <169623@nixpkgs.nixlore.dev>
References: <169623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169623#issuecomment-1110160363
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. https://github.com/NixOS/nixpkgs/pull/170061 has indeed fixed the non-cuda build
2. For CUDA build to work one _does_ need to force the nvcc arguments. Variables like `CMAKE_CUDA_STANDARD` don't seem to have any effect

I've rebased and autosquashed the branch, think it's ready
