From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cudaPackages.cudnn: version bumps; remove patch from name
Date: Thu, 25 May 2023 19:38:04 +0000
Message-ID: <233851.c1563414853@nixpkgs.nixlore.dev>
In-Reply-To: <233851@nixpkgs.nixlore.dev>
References: <233851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233851#issuecomment-1563414853
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> is it possible to build jaxlib/tensorflow with CUDA 11.8 now?

I believe so -- wandb requires tensorflow (it has it in `nativeCheckInputs`) and the `cudatoolkit` change allowed tensorflow/wandb to build successfully.

> also why combine the cudatoolkit and cudnn changes in a single PR? does one depend on the other?

I wasn't thinking; they're distinct and should be separate PRs -- I'll fix that!
