From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.nvidia-ml-py: init 11.515.48
Date: Sat, 01 Oct 2022 10:55:44 +0000
Message-ID: <189028.c1264325502@nixpkgs.nixlore.dev>
In-Reply-To: <189028@nixpkgs.nixlore.dev>
References: <189028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189028#issuecomment-1264325502
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] Works on NixOS
- [ ] Haven't tested `LD_LIBRARY_PATH=...` but I expect it to work
- [ ] Last thing to choose is whether we account for the value of `addOpenGLRunpath.driverLink` right now, or later in https://github.com/NixOS/nixpkgs/pull/158079
