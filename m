From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CMake not working with experimental `nix develop` command
Date: Thu, 23 Nov 2023 18:45:24 +0000
Message-ID: <100829.c1824816969@nixpkgs.nixlore.dev>
In-Reply-To: <100829@nixpkgs.nixlore.dev>
References: <100829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100829#issuecomment-1824816969
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`cmakeConfigurePhase` has to be run before building 

`genericBuild` can be used to run the build sequence
