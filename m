From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mailman related updates
Date: Tue, 09 Nov 2021 17:07:23 +0000
Message-ID: <142153.c964353028@nixpkgs.nixlore.dev>
In-Reply-To: <142153@nixpkgs.nixlore.dev>
References: <142153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142153#issuecomment-964353028
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 142153` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- python38Packages.hug
- python38Packages.mailman
- python38Packages.mailman-hyperkitty
- python39Packages.hug

  26 packages built:

- mailman
- mailman-web (python39Packages.mailman-web)
- pylode
- python38Packages.falcon
- python38Packages.hyperkitty
- python38Packages.jupyterlab
- python38Packages.jupyterlab-git
- python38Packages.jupyterlab_server
- python38Packages.jupytext
- python38Packages.mailman-web
- python38Packages.mujson
- python38Packages.openapi-core
- python38Packages.postorius
- python38Packages.webargs
- python39Packages.falcon
- python39Packages.hyperkitty
- python39Packages.jupyterlab
- python39Packages.jupyterlab-git
- python39Packages.jupyterlab_server
- python39Packages.jupytext
- python39Packages.mailman
- python39Packages.mailman-hyperkitty
- python39Packages.mujson
- python39Packages.openapi-core
- python39Packages.postorius
- python39Packages.webargs

python38Packages.mailman fails with
```
> ERROR: Could not find a version that satisfies the requirement lazr.config (from mailman) (from versions: none)
       > ERROR: No matching distribution found for lazr.config
       ```
