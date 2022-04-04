From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: overhaul of how we package cuda packages
Date: Mon, 04 Apr 2022 21:43:32 +0000
Message-ID: <167016.c1088041661@nixpkgs.nixlore.dev>
In-Reply-To: <167016@nixpkgs.nixlore.dev>
References: <167016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167016#issuecomment-1088041661
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Indeed, most of the libraries don't state they need `libcuda`. That's really bad. So yes, we need to grep and add to the rpath.

I will cross check, but as mentioned earlier I think even when a grep doesn't reveal a `libcuda.so.1` we might actually need it
