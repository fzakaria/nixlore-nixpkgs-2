From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.pytorch: migrate to cudaPackages
Date: Fri, 22 Apr 2022 01:54:53 +0000
Message-ID: <168745.c1105924238@nixpkgs.nixlore.dev>
In-Reply-To: <168745@nixpkgs.nixlore.dev>
References: <168745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168745#issuecomment-1105924238
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some nitpicks:
- cudatoolkit _somehow_ is still part of the _build_ closure (but not runtime closure)
- I'm wondering if with cuda 11.6 I could actually separate libs, includes and nvcc. I had an impression that in 11.6 the behaviour of `FindCUDAToolkit.cmake` is somewhat different

But maybe we should leave both of these questions for future
