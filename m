From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking] ROCm packages
Date: Fri, 20 Dec 2024 01:03:04 +0000
Message-ID: <197885.c2556046434@nixpkgs.nixlore.dev>
In-Reply-To: <197885@nixpkgs.nixlore.dev>
References: <197885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197885#issuecomment-2556046434
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's necessary to design a scheme that allows `-minimal` versions of the largest rocm packages to be built with support for no targets built in and then use env vars which direct the libraries to load code objects for the current hardware from target specific packages, instead of requiring mega packages built for all targets or rebuilding an entire package set for your specific targets.
