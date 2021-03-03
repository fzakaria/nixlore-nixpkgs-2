From: "ralph-amissah" <ralph-amissah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ldc 1.24.0 has stopped building on nixpkgs unstable
Date: Wed, 03 Mar 2021 17:18:53 +0000
Message-ID: <114875.c789902731@nixpkgs.nixlore.dev>
In-Reply-To: <114875@nixpkgs.nixlore.dev>
References: <114875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114875#issuecomment-789902731
X-GitHub-Login: ralph-amissah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for your response.

I was waiting for ldc to work again before I sent a bug report for dmd.

(I think you will find that) **dmd has not built on nixpkgs unstable for months**, and ldc is not used in its build so it seems unlikely that you introduce any new problem here. At least this has been the case for me, and is the reason that I have had to modify dub's default.nix locally to build with ldc (ldmd2) if only that is made available to it in shell.nix That is a fairly minor modification hat may be useful more generally and perhaps I should share that too.

I will see what happens when I try to update to v1.25.0.

To sum up, without having looked yet, I hazard the guess that you are not further breaking dmd (which is already broken) by updating ldc to 1.25.1; and if updating ldc to 1.25.1 works, it may indeed be all that is needed to fix this particular problem, i.e. ldc building.

cc @ThomasMader @lionello here for dmd as well as ldc.
