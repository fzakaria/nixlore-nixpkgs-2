From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pytorch-bin: 1.10.0 -> 1.11.0
Date: Wed, 23 Mar 2022 18:45:20 +0000
Message-ID: <164712.rc833610339@nixpkgs.nixlore.dev>
In-Reply-To: <164712.rc832836916@nixpkgs.nixlore.dev>
References: <164712@nixpkgs.nixlore.dev> <164712.rc832836916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164712#discussion_r833610339
X-GitHub-Login: samuela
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

Now that we have that PR open let's use `fetchpatch` here.
