From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: opencv 4.7.0 in nixpkgs master has link errors
Date: Sat, 04 Feb 2023 15:58:07 +0000
Message-ID: <214124.c1416788026@nixpkgs.nixlore.dev>
In-Reply-To: <214124@nixpkgs.nixlore.dev>
References: <214124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214124#issuecomment-1416788026
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, I'm not very knowledgeable how c++ linking/compiling works, but from the look of this error messages it seems that dependencies of opencv - such as openmp, gstreamer, opencl, etc are missing from the environment. What if you add them explicitly, probably through opencv4.buildInputs?

With dynamic linking, this should never be necessary. If it works with explicit linking against these deps, I would still consider this a bug.
