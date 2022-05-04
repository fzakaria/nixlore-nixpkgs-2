From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wineWowPackages.staging fails to build
Date: Wed, 04 May 2022 14:16:19 +0000
Message-ID: <170946.c1117368294@nixpkgs.nixlore.dev>
In-Reply-To: <170946@nixpkgs.nixlore.dev>
References: <170946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170946#issuecomment-1117368294
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, not really related.  It's good to have a closer look at the logs.  It's always failing to find some generated file, so `--cores 1` works around that reliably, but it takes a long time.  [On Hydra](https://hydra.nixos.org/job/nixpkgs/trunk/wineWowPackages.staging.x86_64-linux) it seems OK, so perhaps its default `--cores 2` suffice usually.
