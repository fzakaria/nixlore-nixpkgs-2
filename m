From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add TensorRT packages
Date: Tue, 21 Jun 2022 10:10:48 +0000
Message-ID: <178397.c1161542906@nixpkgs.nixlore.dev>
In-Reply-To: <178397@nixpkgs.nixlore.dev>
References: <178397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178397#issuecomment-1161542906
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 I appreciate the quick feedback, but this is nowhere ready for review.  I created this draft PR at the suggestion of @SomeoneSerge, after much back and forth in the Nix CUDA Maintainers Matrix room, to ease collaboration efforts on this package.  I am aware of the code quality issues, but I am trying to get this to a state where the derivations will build and the python module finds the necessary libraries at runtime.  Once this actually *works*, I will bring the nix code in line with nixpkgs conventions, and parameterise the version similar to the [mathematica package](https://github.com/NixOS/nixpkgs/blob/b404c4ae49b0707a55e9afdeb3653cc2487d69cc/pkgs/applications/science/math/mathematica/versions.nix).
