From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] WIP: python3Packages.torch: migrate to setupCudaHook
Date: Wed, 02 Aug 2023 12:25:27 +0000
Message-ID: <245516.c1662117501@nixpkgs.nixlore.dev>
In-Reply-To: <245516@nixpkgs.nixlore.dev>
References: <245516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245516#issuecomment-1662117501
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the logs, this torch revision seems to ignore cmake_cudatoolkit_root. Maybe the release is still using the legacy findcuda. I guess I'll just come back to this in 2 weeks
