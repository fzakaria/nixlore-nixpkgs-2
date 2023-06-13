From: "mcwitt" <mcwitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Update JAX
Date: Tue, 13 Jun 2023 15:11:25 +0000
Message-ID: <227145.c1589514671@nixpkgs.nixlore.dev>
In-Reply-To: <227145@nixpkgs.nixlore.dev>
References: <227145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227145#issuecomment-1589514671
X-GitHub-Login: mcwitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GaetanLepage awesome work, I'm very excited for this to land!

In case it's helpful, I figured out how to get the pytest checks working for ml-dtypes 0.0.4 [here](https://github.com/mcwitt/timemachine-flake/blob/0260b5877ec588401204ea4024e03b4d2293a4d9/packages/ml-dtypes.nix). I think the `postPatch` workaround applies to 0.1.0 also.
