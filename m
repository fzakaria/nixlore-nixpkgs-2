From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pytorch-bin: 1.10.0 -> 1.11.0
Date: Wed, 23 Mar 2022 04:28:28 +0000
Message-ID: <164712.rc832836916@nixpkgs.nixlore.dev>
In-Reply-To: <164712@nixpkgs.nixlore.dev>
References: <164712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164712#discussion_r832836916
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/coqui-trainer/conqui-trainer.patch b/pkgs/development/python-modules/coqui-trainer/conqui-trainer.patch
> @@ -0,0 +1,24 @@
> [...]
> +@@ -1,6 +1,6 @@
> + import traceback
> + 
> +-from tensorboardX import SummaryWriter
> ++from torch.utils.tensorboard import SummaryWriter
> + 
> + from trainer.logging.base_dash_logger import BaseDashboardLogger
> +

Can we please contact the upstream about such a change? It is unsustainable for me to maintain it downstream.
