From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking] ROCm packages
Date: Tue, 07 Feb 2023 05:39:39 +0000
Message-ID: <197885.c1420228668@nixpkgs.nixlore.dev>
In-Reply-To: <197885@nixpkgs.nixlore.dev>
References: <197885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197885#issuecomment-1420228668
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@luizirber Try setting these both to false: https://github.com/NixOS/nixpkgs/blob/6e30230a696728c3b14a477911293e257de4873d/pkgs/development/libraries/rocblas/default.nix#L22-L23
This still shouldn't be happening on the benchmark, but whatever it is on your side this _should_ fix it.
(Note: This will take ages)
