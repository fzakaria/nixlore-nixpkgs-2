From: "rodrum" <rodrum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nixpkgs.python39Packages.cartopy
Date: Wed, 22 Mar 2023 16:22:59 +0000
Message-ID: <220607.c1479882833@nixpkgs.nixlore.dev>
In-Reply-To: <220607@nixpkgs.nixlore.dev>
References: <220607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220607#issuecomment-1479882833
X-GitHub-Login: rodrum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kirillrdy Thank you for dealing with this, I really appreciate it. 
I'm working on a project where I need to install a combination of some older libraries of Fortran (gfortran-8), C++, and several specific Python libraries too. The Fortran libraries are not available in the latest versions of Ubuntu, and probably not in the latest versions of macOS. 
Nix is a great solution to make an ad-hoc environment that I could export and share for cross-platform use. This is especially important for research, as you want to be able to share your results and the tools to reproduce your results with other scientists. Currently, I'm using Docker because the computing center I have access to doesn't have the Fortran libraries I need, so I managed to have access to Docker, where I can use the nixos/nix image and therefore satisfy the dependencies of this project. Not ideal, but works as long as I don't use cartopy 3.9. I'll see how it goes with newer Python libraries too, but I'd rather keep the wheels running with what I have.
I'm quite new with nix, so I'm learning my way to make a reproducible environment. For now, I've managed to install the libraries I need, which is just wonderful. Later, I want to make this environment properly reproducible and share the steps with other researchers, so it's easier for them to just install nix and then set up the project and let it calculate things.
