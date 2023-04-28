From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] stdenv: begin work on 256b bootstrap i.e. Trusting Trust
Date: Fri, 28 Apr 2023 17:38:15 +0000
Message-ID: <227914.c1527884292@nixpkgs.nixlore.dev>
In-Reply-To: <227914@nixpkgs.nixlore.dev>
References: <227914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227914#issuecomment-1527884292
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there a 1-pager that explains what the end state of bootstrap should look like for `nixpkgs` (a few crucial package dependency arrows for `stdenv`)? If not, would it be reasonable to ask to outline it in PR? Ideally compared to the current bootstrap we have today.

I have a few idle questions that might steer writing a short overview:
1. How many steps do we need to get `gcc-12` built?
2. Is the result practical for tweaking and porting to other architectures and OSes?
3. Is it expected to be an experiment to tinker from time to time? Or it's expected to be the primary way to build `nixpkgs` "soon" (say, in a year).
4. Do we expect (many) other upstream linux distributions to use it or will it always be a burden to maintain in 2-3 downstream distributions? Toolchains are not easy to maintain by a small group of people.
