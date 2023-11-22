From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.{torch,torch-bin}: 2.0.1 -> 2.1.1
Date: Wed, 22 Nov 2023 18:18:59 +0000
Message-ID: <259068.c1823260349@nixpkgs.nixlore.dev>
In-Reply-To: <259068@nixpkgs.nixlore.dev>
References: <259068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259068#issuecomment-1823260349
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ConnorBaker @GaetanLepage just a reminder that I have confirmed `rm cmake/Modules/FindCUDAToolkit.cmake` to work (you'd also need to patch setup.py to propagate the CMAKE_CUDAToolkit_ROOT and .._INCLUDE_DIR again though, since we don't pass the cmake flags directly): https://github.com/SomeoneSerge/nixpkgs/pull/10/commits/c2b2f750007a5e145f6e3d033536fe3390b6abbe
