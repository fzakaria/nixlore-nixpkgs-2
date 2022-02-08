From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Unbreak xine-lib, xine-ui and dvdstyler
Date: Tue, 08 Feb 2022 21:10:51 +0000
Message-ID: <158703.c1033065351@nixpkgs.nixlore.dev>
In-Reply-To: <158703@nixpkgs.nixlore.dev>
References: <158703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158703#issuecomment-1033065351
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is `xine-ui` failing, not `xine-lib`.

And [it was failing on Hydra](https://hydra.nixos.org/job/nixpkgs/trunk/xine-ui.aarch64-linux) since it was bumped from 0.99.12 to 0.99.13
