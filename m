From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python310Packages.jupyterlab: 3.6.3 -> 4.0.3
Date: Thu, 03 Aug 2023 01:53:40 +0000
Message-ID: <244209.c1663184109@nixpkgs.nixlore.dev>
In-Reply-To: <244209@nixpkgs.nixlore.dev>
References: <244209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244209#issuecomment-1663184109
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure why these packages had been successfully built.
python310Packages.experiment-utilities
python310Packages.jupyter-contrib-nbextensions
python310Packages.jupyter-nbextensions-configurator

Should we patch them to use `nbclassic` or `jupyter-server` instead of `notebook>=7`?
