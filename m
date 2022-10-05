From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: Enable oomd
Date: Wed, 05 Oct 2022 09:05:28 +0000
Message-ID: <169613.c1268158827@nixpkgs.nixlore.dev>
In-Reply-To: <169613@nixpkgs.nixlore.dev>
References: <169613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169613#issuecomment-1268158827
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli 
> Maybe we should give this VM some swap?

I tried with 1GB swap, but the bad process is still quickly and accurately killed by the kernel OOM killer after seconds. :thinking:
Maybe the swap on our virtual disk is still too fast. :thinking:
