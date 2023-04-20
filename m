From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tokenizers: 0.12.1 -> 0.13.3
Date: Thu, 20 Apr 2023 13:42:34 +0000
Message-ID: <227126.c1516353017@nixpkgs.nixlore.dev>
In-Reply-To: <227126@nixpkgs.nixlore.dev>
References: <227126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227126#issuecomment-1516353017
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like dalle-mini and shap were already failing before this update - I'm not sure about vqgan-jax though, because it has an unfree license.

- https://hydra.nixos.org/job/nixpkgs/trunk/python310Packages.dalle-mini.x86_64-linux
- https://hydra.nixos.org/job/nixpkgs/trunk/python310Packages.shap.x86_64-linux
