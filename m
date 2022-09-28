From: "DPDmancul" <DPDmancul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] quarto: init at 1.1.189
Date: Wed, 28 Sep 2022 22:04:07 +0000
Message-ID: <186697.c1261510742@nixpkgs.nixlore.dev>
In-Reply-To: <186697@nixpkgs.nixlore.dev>
References: <186697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186697#issuecomment-1261510742
X-GitHub-Login: DPDmancul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there a way to make the engines dependency optional?
For example if I want to use this with Julia or without an engine it downloads and uselessly installs also R, python and jupyter.

I'm not skilled in Nix yet but maybe changing `${python3`... with `${pkgs.python3`... (and the same for R) should print the path without ensuring the dependency to be installed. Then maybe some overidable options can be added to install engines (which can be defaulted to true in order to not making a breaking change).
