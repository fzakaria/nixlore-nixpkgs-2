From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cudaPackages.cudatoolkit: use nix-built dependencies to avoid spurious failures
Date: Mon, 10 Apr 2023 19:31:14 +0000
Message-ID: <224646.c1502220037@nixpkgs.nixlore.dev>
In-Reply-To: <224646@nixpkgs.nixlore.dev>
References: <224646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224646#issuecomment-1502220037
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aaronmondal offtopic, but it would seem that you and your colleagues are familiar with Bazel? It is my impression that there's quite a bit of struggle with Bazel in nixpkgs: [platform-dependent `fetchAttrs.sha256`](https://github.com/NixOS/nixpkgs/pull/224846#issuecomment-1499027025)s, [bazel ignoring our buildInputs and nativeBuildInputs](https://github.com/NixOS/nixpkgs/issues/220341#issuecomment-1501210485), and probably much more. We mostly put up with this for the packages like jax and tensorflow, but I believe we could do better, only maybe we lack the expertise and motivation. I wonder if any of you would be interested in having a look at the Bazel situation in nixpkgs

P.S. I'd have asked on the discord linked on eomii.org, but it insists that I provide a phone number 😅
