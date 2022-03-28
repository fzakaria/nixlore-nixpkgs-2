From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python39Packages.google-auth-oauthlib: 0.4.6 -> 0.5.1
Date: Mon, 28 Mar 2022 01:30:15 +0000
Message-ID: <165984.c1080088990@nixpkgs.nixlore.dev>
In-Reply-To: <165984@nixpkgs.nixlore.dev>
References: <165984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165984#issuecomment-1080088990
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke 

dm-haiku
optax
pytorch
pytorchWithCuda
tensorflow
tensorflow-bin
tensorflow-datasets
torchvision
flax

and likely many others as was shown in https://github.com/NixOS/nixpkgs/pull/165984#issuecomment-1080044479. Why was this merged? Can you please revert?

See https://github.com/NixOS/nixpkgs/issues/166020 for more info.
