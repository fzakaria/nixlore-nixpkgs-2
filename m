From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] prometheus-dmarc-exporter: don't use poetry2nix
Date: Fri, 27 May 2022 02:59:29 +0000
Message-ID: <174804.c1139233072@nixpkgs.nixlore.dev>
In-Reply-To: <174804@nixpkgs.nixlore.dev>
References: <174804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174804#issuecomment-1139233072
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it should at least be up to the maintainer @Ma27 to decide whether to use poetry2nix.
However I'd argue that we should strive to avoid poetry2nix in Nixpkgs because it
* creates more load for Hydra and uses more disk space
* delays security updates
* negates the intermediate step of distro maintainers vetting software
