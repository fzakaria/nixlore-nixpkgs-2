From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Build arbitrary Julia package environments in Nixpkgs
Date: Sat, 24 Jun 2023 01:50:27 +0000
Message-ID: <225513.c1605229965@nixpkgs.nixlore.dev>
In-Reply-To: <225513@nixpkgs.nixlore.dev>
References: <225513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225513#issuecomment-1605229965
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aha, the problem with Julia 1.9 is due to the new [weak dependencies](https://github.com/JuliaLang/Pkg.jl/blob/master/docs/src/creating-packages.md#weak-dependencies) feature in `Pkg.jl`. Just have to figure out how to resolve these when computing the closure...
